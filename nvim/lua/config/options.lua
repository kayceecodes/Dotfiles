vim.g.mapleader = " "
vim.g.maplocalleader = " "

local dotnet_tools = vim.fn.expand("~/.dotnet/tools")
if vim.fn.isdirectory(dotnet_tools) == 1 then
  vim.env.PATH = dotnet_tools .. ":" .. (vim.env.PATH or "")
end

if
  vim.fn.executable("wl-copy") == 1
  or vim.fn.executable("xclip") == 1
  or vim.fn.executable("xsel") == 1
then
  vim.opt.clipboard = "unnamedplus"
end
