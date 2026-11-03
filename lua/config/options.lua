vim.opt.termguicolors = true
vim.opt.wildmenu = true
vim.g.have_nerd_font = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = false
vim.opt.linebreak = true
vim.opt.mouse = ""
vim.opt.pumheight = 10
vim.opt.showmode = false

-- Comprueba que sea un PE real (cabecera MZ) y no una descarga fallida
local function is_windows_binary(name)
  local path = vim.fn.exepath(name)
  local f = path ~= "" and io.open(path, "rb")
  if not f then
    return false
  end
  local magic = f:read(2)
  f:close()
  return magic == "MZ"
end

if vim.fn.has("wsl") == 1 and is_windows_binary("win32yank.exe") then
  -- win32yank convierte CRLF -> LF sin añadir newline final y maneja UTF-8
  vim.g.clipboard = {
    name = "win32yank-wsl",
    copy = {
      ["+"] = { "win32yank.exe", "-i", "--crlf" },
      ["*"] = { "win32yank.exe", "-i", "--crlf" },
    },
    paste = {
      ["+"] = { "win32yank.exe", "-o", "--lf" },
      ["*"] = { "win32yank.exe", "-o", "--lf" },
    },
    cache_enabled = 0,
  }
elseif
  vim.fn.has("wsl") == 1
  and vim.fn.executable("clip.exe") == 1
  and vim.fn.executable("powershell.exe") == 1
then
  -- Out.Write evita el `r`n que PowerShell añade al final (el ^M de la
  -- última línea)
  local paste_from_windows_clipboard = {
    "powershell.exe",
    "-NoLogo",
    "-NoProfile",
    "-Command",
    "[Console]::OutputEncoding = [Text.UTF8Encoding]::new(); "
      .. "$c = Get-Clipboard -Raw; "
      .. "if ($c) { [Console]::Out.Write($c.Replace(\"`r\", \"\")) }",
  }

  vim.g.clipboard = {
    name = "WslClipboard",
    copy = {
      ["+"] = { "clip.exe" },
      ["*"] = { "clip.exe" },
    },
    paste = {
      ["+"] = paste_from_windows_clipboard,
      ["*"] = paste_from_windows_clipboard,
    },
    cache_enabled = 0,
  }
end

-- Pegado vía terminal (bracketed paste) en cualquier SO: quitar CR de CRLF
vim.paste = (function(orig)
  return function(lines, phase)
    for i, line in ipairs(lines) do
      lines[i] = (line:gsub("\r$", ""))
    end
    return orig(lines, phase)
  end
end)(vim.paste)

vim.schedule(function()
  vim.opt.clipboard = "unnamedplus"
end)

vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.o.splitbelow = true
vim.o.splitright = true
vim.opt.colorcolumn = "80"
vim.opt.shiftwidth = 2
vim.opt.smartindent = true
vim.opt.softtabstop = 2
vim.opt.tabstop = 2
vim.opt.list = true
vim.opt.listchars = { tab = "⇥ ", trail = "+", space = "·", nbsp = "⣿" }
vim.opt.inccommand = "split"
vim.opt.cursorline = true
vim.opt.scrolloff = 10
vim.opt.cmdheight = 1
vim.opt.swapfile = false

-- Neovim 0.12: bordes globales para floating windows y popup menu
vim.opt.winborder = "single"
vim.opt.pumborder = "single"

-- Netrw desactivado
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
