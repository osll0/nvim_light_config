-- ~/.config/nvim/lua/plugins/treesitter.lua
return {
  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    build = ":TSUpdate",
    opts = {
      -- 42 과제 및 기본 환경에 필요한 언어들
      ensure_installed = {
        "c", "cpp", "make", "python", -- 주력 언어
        "lua", "vim", "vimdoc", "query", -- 설정 언어
        "bash", "json", "yaml", "markdown", "markdown_inline" -- 유틸리티
      },
      
      -- 자동 설치 활성화 (설치되지 않은 언어 파일 열 때 유용)
      auto_install = true,

      -- 문법 강조 설정
      highlight = {
        enable = true,
        -- 코드 가독성을 위해 추가 설정 가능
        additional_vim_regex_highlighting = false,
      },

      -- 스마트 인덴트
      indent = { enable = true },

      -- 증분 선택 (핵심 기능!)
      -- <Enter>로 범위를 넓히고, <Backspace>로 범위를 좁힙니다.
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<Enter>",
          node_incremental = "<Enter>",
          scope_incremental = "<Tab>",
          node_decremental = "<BS>",
        },
      },
    },
    config = function(_, opts)
      local ok, ts_configs = pcall(require, "nvim-treesitter.configs")
      if ok then
        ts_configs.setup(opts)
      end
    end,
  },
}
