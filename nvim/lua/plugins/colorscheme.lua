local transparent_groups = {
  "Normal",
  "NormalNC",
  "SignColumn",
  "LineNr",
  "CursorLineNr",
  "NonText",
  "SpecialKey",
  "FoldColumn",
  "ColorColumn",
  "WinBar",
  "WinBarNC",
  "WinSeparator",
  "VertSplit",
  "MsgArea",
  "MsgSeparator",
}

local function clear_backgrounds()
  for _, group in ipairs(transparent_groups) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.bg = nil
    vim.api.nvim_set_hl(0, group, hl)
  end
end

return {
  {
    "olimorris/onedarkpro.nvim",
    lazy = false,
    priority = 1000,
  },
  {
    "arturgoms/moonbow.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent_mode = true,
      overrides = {
        NormalFloat = { bg = "#0D1016" },
        FloatBorder = { fg = "#4D5566", bg = "#0D1016" },
        Pmenu = { fg = "#B3B1AD", bg = "#0D1016" },
        NotifyBackground = { bg = "#0D1016" },
        WhichKeyFloat = { fg = "#B3B1AD", bg = "#0D1016" },
        LazyNormal = { fg = "#B3B1AD", bg = "#0D1016" },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "moonbow",
    },
  },
  {
    "LazyVim/LazyVim",
    opts = function()
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "moonbow",
        callback = clear_backgrounds,
      })
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        callback = clear_backgrounds,
      })
    end,
  },
}
