local M = {}

function M.reveal(path)
  if not path or path == "" then
    return
  end
  if vim.fn.executable("explorer.exe") ~= 1 then
    vim.notify("Windows File Explorer is not available", vim.log.levels.ERROR)
    return
  end

  path = vim.fn.fnamemodify(path, ":p"):gsub("/+$", "")
  if vim.fn.has("wsl") == 1 then
    local result = vim.system({ "wslpath", "-w", path }, { text = true }):wait()
    if result.code ~= 0 then
      vim.notify("Could not convert path for File Explorer: " .. (result.stderr or ""), vim.log.levels.ERROR)
      return
    end
    path = result.stdout:gsub("[\r\n]+$", "")
  end

  -- Keep the path separate from /select, so WSL handles spaces correctly.
  local job = vim.fn.jobstart({ "explorer.exe", "/select,", path }, { detach = true })
  if job <= 0 then
    vim.notify("Could not start Windows File Explorer", vim.log.levels.ERROR)
  end
end

return M
