# 🐞 Debugging Cheat Sheet

> Personal debug keys/shortcuts reference (Neovim LazyVim + VS Code).  
> **Color legend:** 🟦 Neovim/DAP &nbsp; 🟩 DAP UI/Popups &nbsp; 🟪 .NET/Dotnet &nbsp; 🟧 VS Code Debug &nbsp; 🟨 VS Code Debug UI/Nav

---

## 🟦 Neovim (LazyVim) — Debug (DAP) Keys
*Source: LazyVim DAP extra (`<leader>d...`), leader is usually `Space`.*

| 🔑 Key | ⚡ Action | 📝 Notes |
|---|---|---|
| `<leader>db` | 🔴 Toggle Breakpoint | Add/remove breakpoint on current line |
| `<leader>dB` | ❓ Conditional Breakpoint | Prompts for breakpoint condition |
| `<leader>dc` | ▶️ Run / Continue | Start debug session or continue execution |
| `<leader>da` | 🧰 Run with Args | Continue/start; prompts for args |
| `<leader>dC` | 🎯 Run to Cursor | Run until cursor line |
| `<leader>dg` | ↪️ Go to Line (No Execute) | Jump cursor context in debug (no exec) |
| `<leader>di` | ⬇️ Step Into | Step into function/call |
| `<leader>dO` | ⤵️ Step Over | Step over current line |
| `<leader>do` | ⬆️ Step Out | Step out of current function |
| `<leader>dj` | 🧵 Stack Down | Move down the stack frame |
| `<leader>dk` | 🧵 Stack Up | Move up the stack frame |
| `<leader>dl` | 🔁 Run Last | Re-run last debug configuration |
| `<leader>dP` | ⏸️ Pause | Pause running program |
| `<leader>dt` | ⏹️ Terminate | Stop/terminate debug session |
| `<leader>dr` | 💬 Toggle REPL | Open/close DAP REPL |
| `<leader>ds` | 📋 Session | Show current debug session info |
| `<leader>dw` | 🪟 Widgets | DAP UI widgets (hover/inspect) |

---

## 🟩 Neovim — DAP UI / Popups / Windows (what pops up)
*DAP UI opens automatically on debug start and closes on exit/terminate (LazyVim config).*

| 🔑 Key / Action | ⚡ Action | 📝 Notes |
|---|---|---|
| `<leader>du` | 🪟 Toggle DAP UI | Show/hide the full debug UI layout |
| `<leader>de` | 🧮 Eval | Evaluate expression (works in Normal & Visual mode) |
| (visual select) + `<leader>de` | 🧮 Eval Selection | Evaluate highlighted expression |

### 🧩 DAP UI Panels (default layout)
| 🪟 Panel | 🧭 What it shows |
|---|---|
| **Scopes** | Local/global variables in current frame |
| **Watches** | Watched expressions |
| **Stacks** | Call stack / frames (navigate frames here) |
| **Breakpoints** | List of breakpoints |
| **REPL** | Debug REPL (run debug commands/expressions) |
| **Console** | Debug adapter/program output |

### 🧭 Navigating DAP UI windows/popups
| 🔑 Key | ⚡ Action |
|---|---|
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move between split windows (DAP panels/editor) |
| `<C-w>w` | Cycle windows |
| `<C-w>p` | Jump to previous window |
| `q` | Close floating/popup window (common in LazyVim floats) |
| `<Esc>` | Close/leave floating prompt/input |
| `j` / `k` (or arrows) | Move inside lists (stacks/breakpoints/watches) |
| `<Enter>` | Select/expand item in DAP UI panels |
| Mouse click | Focus/select panel or item (if mouse enabled) |

> Tip: Use `<leader>du` to bring the UI back if you closed it; use `<leader>dr` for REPL quick access.

---

## 🟪 .NET / Dotnet Debugging (Neovim setup)
*From `~/.dotfiles/nvim/lua/plugins/dotnet.lua` (uses `netcoredbg`).*

| 🧩 Item | 📌 Detail |
|---|---|
| 🔌 Adapter | `netcoredbg` (also aliased as `coreclr`) via Mason (`ensure_installed = { "netcoredbg" }`) |
| 🚀 Launch config | `"Launch .NET project (pick .dll)"` (type `netcoredbg`, request `launch`) |
| 📂 DLL picker popup | On launch, a `vim.ui.select` prompt appears: **"Select .dll to launch"** |
| ⭐ Picker behavior | Auto-finds `**/bin/**/*.dll` (skips `.resources.dll`/`/ref/`); marks project-matching DLL with `*` and sorts it first |
| 🧭 Picker navigation | Type to filter, `j/k` or arrows to move, `<Enter>` to confirm, `<Esc>` to cancel |
| 📄 Filetypes | Configured for `cs`, `fsharp`, `vb` |
| 🧪 Tests (Neotest) | `neotest-vstest` adapter configured (run/debug tests via Neotest if keymaps enabled) |

**Typical .NET debug flow (nvim):**
1. Open a `.cs` file in the project.
2. `<leader>db` to set breakpoints.
3. `<leader>dc` to start → pick the `*.dll` in the popup.
4. Use step keys (`di`/`dO`/`do`) and inspect with `<leader>du` / `<leader>de` / `<leader>dw`.

---

## 🟧 VS Code — Debugging Keys (Defaults + Custom)
*Custom binding found in `~/.config/Code/User/keybindings.json`; others are common VS Code defaults.*

| 🔑 Key | ⚡ Action | 📝 Notes |
|---|---|---|
| `F5` | ▶️ Start Debugging / Continue | Start or continue |
| `Ctrl+F5` | 🏃 Run Without Debugging | Run with no debugger attached |
| `F9` | 🔴 Toggle Breakpoint | Add/remove breakpoint |
| `F10` | ⤵️ Step Over | Step over |
| `F11` | ⬇️ Step Into | Step into |
| `Shift+F11` | ⬆️ Step Out | Step out |
| `Shift+F5` | ⏹️ Stop Debugging | Terminate session |
| `Ctrl+Shift+F5` | 🔁 Restart Debugging | Restart session |
| `F6` | ⏸️ Pause | Pause (when available) |
| `Ctrl+K V` | 📦 Focus Variables View | **Custom** (when Debug Variables view active) |
| `Ctrl+Shift+D` | 🐞 Open Run & Debug View | Show debug sidebar/container |
| `Ctrl+Shift+Y` | 🧾 Open Debug Console | Focus Debug Console panel |
| `Ctrl+\`` | 🖥️ Toggle Terminal | (custom in your config; also useful during debug) |

> Note: VS Code also supports `Run and Debug` from the Command Palette (`Ctrl+Shift+P`) → "Debug: ...".

---

## 🟨 VS Code — Debug UI / Panels / Navigation (what pops up)
| 🪟 UI / Panel | 🧭 How to open/navigate | 📝 Notes |
|---|---|---|
| **Run and Debug view** | `Ctrl+Shift+D` | Launch configs, VARIABLES/WATCH/CALL STACK/BREAKPOINTS panes |
| **Variables pane** | `Ctrl+K V` (custom) / click pane | Inspect locals/globals (your custom binding focuses it) |
| **Watch pane** | Inside Run & Debug view | Add/watch expressions |
| **Call Stack pane** | Inside Run & Debug view | Click frames to navigate stack |
| **Breakpoints pane** | Inside Run & Debug view | Enable/disable/remove breakpoints |
| **Debug Console** | `Ctrl+Shift+Y` | Evaluate expressions, see debug output |
| **Debug toolbar (floating)** | Appears when debugging starts | Continue/Step Over/Into/Out/Restart/Stop buttons |
| **Hover inspect popup** | Hover variable in editor while paused | Quick value preview |
| **Inline values** | Shown in editor while paused | Values rendered beside code (when enabled) |
| **Editor peek/navigation** | Click Call Stack frame | Jumps editor to frame location |

### 🧭 General VS Code navigation useful during debug
| 🔑 Key | ⚡ Action |
|---|---|
| `Ctrl+Shift+P` | Command Palette (run any `Debug:` command) |
| `Ctrl+P` | Quick open file |
| `Ctrl+Tab` | Switch open editors |
| `Ctrl+` ` (backtick) | Toggle integrated terminal |
| `Ctrl+B` | Toggle sidebar visibility |

---

## 🧠 Quick Reference (most used)
| 🎯 Goal | 🟦 Neovim | 🟧 VS Code |
|---|---|---|
| Toggle breakpoint | `<leader>db` | `F9` |
| Start/Continue | `<leader>dc` | `F5` |
| Step over / into / out | `<leader>dO` / `<leader>di` / `<leader>do` | `F10` / `F11` / `Shift+F11` |
| Stop | `<leader>dt` | `Shift+F5` |
| Debug UI / Variables | `<leader>du` | `Ctrl+Shift+D` / `Ctrl+K V` |
| Eval / REPL / Console | `<leader>de` / `<leader>dr` | Debug Console (`Ctrl+Shift+Y`) |
