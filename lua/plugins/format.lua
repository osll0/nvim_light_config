-- ~/.config/nvim/lua/plugins/format.lua
return {
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    cmd = { "ConformInfo" },
    keys = {
      {
        -- 단축키로 포맷팅 실행
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_fallback = true })
        end,
        mode = { "n", "v" }, -- 노멀 모드와 비주얼 모드(선택 영역 정렬) 모두 지원
        desc = "코드 포맷팅 (정렬)",
      },
    },
    opts = {
      -- 언어별 포맷터 지정
      formatters_by_ft = {
        lua = { "stylua" },
        cpp = { "clang-format" },
        c = { "clang-format" },
        -- 필요 시 다른 언어도 추가 가능
        -- python = { "isort", "black" },
      },
      -- 자동 포맷팅 비활성화 (요청하신 대로 직접 실행만 가능)
      format_on_save = false,
    },
  },
}
