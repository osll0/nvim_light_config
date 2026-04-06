-- ~/.config/nvim/lua/plugins/oil.lua
return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "Oil",
    keys = {
      { "<leader>o", "<cmd>Oil<cr>", desc = "Oil 탐색기 열기" },
    },
    opts = {
      -- 파일을 저장(:w)할 때 실제 파일 시스템에 반영할지 묻는 창 표시
      skip_confirm_for_simple_edits = false,
      -- 보기 설정
      view_options = {
        -- 숨김 파일(.git 등) 표시 여부
        show_hidden = true,
      },
      -- 창 설정
      float = {
        padding = 2,
        max_width = 0,
        max_height = 0,
        border = "rounded",
      },
    },
  },
}
