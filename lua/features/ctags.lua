local M = {}
local last_run = {}
local MIN_INTERVAL = 5

function M.regenerate(bufnr)
  bufnr = bufnr or 0
  local root = vim.fs.root(bufnr, { ".git", "Makefile" })
  if not root then 
    root = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)) 
  end

  -- .git이나 Makefile이 없으면 실행 안 함
  if not (vim.loop.fs_stat(root .. "/.git") or vim.loop.fs_stat(root .. "/Makefile")) then
    return
  end

  local now = os.time()
  if last_run[root] and (now - last_run[root] < MIN_INTERVAL) then return end
  last_run[root] = now

  vim.fn.jobstart({ "ctags", "-R", root }, {
    detach = true,
    on_stderr = function(_, data)
      if data and #data > 0 then 
        -- vim.notify(table.concat(data, "\n"), vim.log.levels.WARN) 
      end 
    end,
  })
end

return M
