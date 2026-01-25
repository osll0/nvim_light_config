-- ~/.config/nvim/lua/plugins/comment.lua
return {
  {
    "numToStr/Comment.nvim",
    -- 키를 누를 때 로드되도록 설정
    keys = {
      { "<C-_>", desc = "주석 토글 (줄)" },
      { "<C-/>", desc = "주석 토글 (줄)" },
      { "<C-_>", mode = "x", desc = "주석 토글 (선택 영역)" },
      { "<C-/>", mode = "x", desc = "주석 토글 (선택 영역)" },
      { "<A-/>", desc = "블록 주석 토글" },
      { "<A-/>", mode = "x", desc = "블록 주석 토글 (선택 영역)" },
    },
    opts = {
      -- 기본 gc, gb 매핑을 유지하려면 빈 테이블 혹은 기본 설정을 넣습니다.
      mappings = {
        basic = true,
        extra = true,
      },
    },
    config = function(_, opts)
      local comment = require("Comment")
      comment.setup(opts)

      local api = require("Comment.api")
      local esc = vim.api.nvim_replace_termcodes("<ESC>", true, false, true)

      -- 노멀 모드 매핑
      vim.keymap.set("n", "<C-_>", api.toggle.linewise.current, { desc = "주석 토글" })
      vim.keymap.set("n", "<C-/>", api.toggle.linewise.current, { desc = "주석 토글" })
      vim.keymap.set("n", "<A-/>", api.toggle.blockwise.current, { desc = "블록 주석 토글" })

      -- 비주얼 모드 매핑 (선택 영역 해제 후 토글 로직)
      local function visual_toggle(method)
        return function()
          vim.api.nvim_feedkeys(esc, "nx", false)
          api.toggle[method](vim.fn.visualmode())
        end
      end

      vim.keymap.set("x", "<C-_>", visual_toggle("linewise"), { desc = "주석 토글" })
      vim.keymap.set("x", "<C-/>", visual_toggle("linewise"), { desc = "주석 토글" })
      vim.keymap.set("x", "<A-/>", visual_toggle("blockwise"), { desc = "블록 주석 토글" })
    end,
  },
}
