local M = {}

function M.current_file_path()
  local path = vim.api.nvim_buf_get_name(0)
  if path == "" then
    return nil
  end

  return vim.fn.fnamemodify(path, ":.")
end

function M.copy_current_file_path(opts)
  opts = opts or {}

  local path = M.current_file_path()
  if not path then
    if opts.notify ~= false then
      vim.notify("Current buffer has no file path", vim.log.levels.WARN)
    end
    return nil
  end

  vim.fn.setreg('"', path)
  vim.fn.setreg("+", path)

  if opts.notify ~= false then
    vim.notify("Copied path: " .. path)
  end

  return path
end

local function format_diagnostic(path, d)
  local text = string.format(
    "%s:%d:%d [%s] %s",
    path,
    d.lnum + 1,
    d.col + 1,
    vim.diagnostic.severity[d.severity] or "?",
    d.message
  )

  local origin = {}
  if d.source then
    table.insert(origin, (d.source:gsub("%.$", "")))
  end
  if d.code then
    table.insert(origin, tostring(d.code))
  end
  if #origin > 0 then
    text = text .. " (" .. table.concat(origin, ": ") .. ")"
  end

  return text
end

function M.copy_diagnostics(opts)
  opts = opts or {}

  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local lnum = row - 1
  local diags = vim.diagnostic.get(0, { lnum = lnum })

  if #diags == 0 then
    if opts.notify ~= false then
      vim.notify("No diagnostics on current line", vim.log.levels.WARN)
    end
    return nil
  end

  -- Prefer diagnostics under the cursor; fall back to the whole line
  local under_cursor = vim.tbl_filter(function(d)
    local end_col = d.end_col or d.col
    local ends_later = (d.end_lnum or lnum) > lnum
    return d.col <= col and (ends_later or col < math.max(end_col, d.col + 1))
  end, diags)
  if #under_cursor > 0 then
    diags = under_cursor
  end

  table.sort(diags, function(a, b)
    if a.severity ~= b.severity then
      return a.severity < b.severity
    end
    return a.col < b.col
  end)

  local path = M.current_file_path() or "[No Name]"
  local lines = vim.tbl_map(function(d)
    return format_diagnostic(path, d)
  end, diags)
  local text = table.concat(lines, "\n")

  vim.fn.setreg('"', text)
  vim.fn.setreg("+", text)

  if opts.notify ~= false then
    vim.notify(string.format("Copied %d diagnostic(s)", #diags))
  end

  return text
end

return M
