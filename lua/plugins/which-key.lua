return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300 -- 팝업이 뜨는 대기 시간 (ms)
  end,
  opts = {
    -- 여기에 추가적인 설정을 넣을 수 있습니다.
  },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)

    -- 키맵 그룹 이름 설정 (그룹으로 묶어서 보여주면 더 깔끔합니다)
    wk.register({
      ["<leader>"] = {
        g = { name = "+Generate (C++)" }, -- <leader>g 뒤에 붙는 키들을 Generate 그룹으로 묶음
        c = { name = "+Code/Function" },  -- <leader>c 뒤에 붙는 키들을 Code 그룹으로 묶음
        f = { name = "+File/Find" },      -- Telescope 등 파일 관련
      },
    })
  end,
}
