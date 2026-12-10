return {
  {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor", "cshtml" },
    init = function()
      vim.lsp.config("roslyn", {
        settings = {
          ["csharp|inlay_hints"] = {
            csharp_enable_inlay_hints_for_implicit_object_creation = true,
            csharp_enable_inlay_hints_for_implicit_variable_types = true,
            csharp_enable_inlay_hints_for_lambda_parameter_types = true,
            csharp_enable_inlay_hints_for_types = true,
          },
          ["csharp|code_lens"] = {
            dotnet_enable_references_code_lens = true,
            dotnet_enable_tests_code_lens = true,
          },
          ["csharp|completion"] = {
            dotnet_show_completion_items_from_unimported_namespaces = true,
            dotnet_provide_regex_completions = true,
            dotnet_show_name_completion_suggestions = true,
          },
          ["csharp|formatting"] = {
            dotnet_organize_imports_on_format = true,
          },
        },
      })
    end,
    opts = {
      filewatching = "auto",
      broad_search = true,
    },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = { "netcoredbg" },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "c_sharp" },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        cs = { "csharpier" },
      },
    },
  },
  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      local dap = require("dap")
      if not dap.adapters.netcoredbg then
        dap.adapters.netcoredbg = {
          type = "executable",
          command = "netcoredbg",
          args = { "--interpreter=vscode" },
          options = { detached = false },
        }
      end
      if not dap.adapters.coreclr then
        dap.adapters.coreclr = dap.adapters.netcoredbg
      end

      local function project_assembly()
        local start = vim.api.nvim_buf_get_name(0)
        start = start ~= "" and vim.fn.fnamemodify(start, ":p:h") or vim.fn.getcwd()
        local csproj = vim.fs.find(function(name)
          return name:match("%.csproj$")
        end, { upward = true, path = start, type = "file" })[1]
        if not csproj then
          return nil
        end
        local ok, lines = pcall(vim.fn.readfile, csproj)
        if ok then
          local asm = table.concat(lines, "\n"):match("<AssemblyName>%s*([^<%s][^<]-)%s*</AssemblyName>")
          if asm then
            return vim.trim(asm)
          end
        end
        return vim.fn.fnamemodify(csproj, ":t:r")
      end

      local function select_dll()
        return coroutine.create(function(dap_run_co)
          local main = project_assembly()
          local function is_main(path)
            return main ~= nil and vim.fn.fnamemodify(path, ":t:r") == main
          end
          local items = vim.fn.globpath(vim.fn.getcwd(), "**/bin/**/*.dll", 0, 1)
          items = vim.tbl_filter(function(path)
            return not path:match("%.resources%.dll$") and not path:match("/ref/")
          end, items)
          table.sort(items, function(a, b)
            local am, bm = is_main(a), is_main(b)
            if am ~= bm then
              return am
            end
            return a < b
          end)
          vim.ui.select(items, {
            prompt = "Select .dll to launch",
            format_item = function(path)
              local rel = vim.fn.fnamemodify(path, ":~:.")
              return is_main(path) and ("* " .. rel) or rel
            end,
          }, function(choice)
            if choice then
              coroutine.resume(dap_run_co, choice)
            end
          end)
        end)
      end

      local function patch_configs()
        for _, lang in ipairs({ "cs", "fsharp", "vb" }) do
          for _, config in ipairs(dap.configurations[lang] or {}) do
            if config.type == "netcoredbg" or config.type == "coreclr" then
              config.program = select_dll
            end
          end
        end
      end

      for _, lang in ipairs({ "cs", "fsharp", "vb" }) do
        if not dap.configurations[lang] then
          dap.configurations[lang] = {
            {
              type = "netcoredbg",
              name = "Launch .NET project (pick .dll)",
              request = "launch",
              program = select_dll,
              cwd = "${workspaceFolder}",
            },
          }
        end
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("dotnet_dap_dll_picker", { clear = true }),
        pattern = { "cs", "fsharp", "vb" },
        callback = function()
          vim.schedule(patch_configs)
        end,
      })
      vim.schedule(patch_configs)
    end,
  },
  {
    "nvim-neotest/neotest",
    optional = true,
    dependencies = { "Nsidorenco/neotest-vstest" },
    opts = {
      adapters = {
        ["neotest-vstest"] = {},
      },
    },
  },
}
