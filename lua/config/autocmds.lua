local aug = vim.api.nvim_create_augroup
local au = vim.api.nvim_create_autocmd

-- Yank 후 하이라이트
local yank_grp = aug("YankHighlight", { clear = true })
au("TextYankPost", {
  group = yank_grp,
  callback = function()
    vim.highlight.on_yank({
      higroup = "IncSearch", -- 하이라이트 색 (colorscheme에 따라 다름)
      timeout = 120,         -- 표시 시간 (ms)
    })
  end,
})

-- ========== ctags 자동 갱신 (Git/Makefile 루트에서만) ==========
-- 로직은 lua/features/ctags.lua에 위치
au("BufWritePost", {
  pattern = { "*.c", "*.h", "*.cpp", "*.hpp" },
  callback = function(args)
    require("features.ctags").regenerate(args.buf)
  end,
})

-- 3. tagfunc 강제 초기화 (LSP가 덮어쓰는 것 방지)
au({ "LspAttach", "BufEnter" }, {
  group = aug("ForceCtagsTagfunc", { clear = true }),
  callback = function(args)
    if args.buf then vim.bo[args.buf].tagfunc = "" end
  end,
})
