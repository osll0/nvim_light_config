--[[ -- ~/.config/nvim/lua/plugins/theme.lua
return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "moon",       -- storm, night, moon, day
      transparent = false,
      styles = { comments = { italic = true }, keywords = { italic = false } },
    },
  },
} ]]

-- ~/.config/nvim/lua/plugins/theme.lua
return {
  {
    "folke/tokyonight.nvim",
    lazy = false,    -- 테마는 항상 가장 먼저 로드되어야 함
    priority = 1000, -- 로딩 우선순위 최상위
    opts = {
      style = "moon", -- storm, night, moon, day 중 선택
      transparent = false, -- 배경 투명도 여부
      styles = {
        comments = { italic = true },
        keywords = { italic = false },
        sidebars = "dark", -- nvim-tree 같은 사이드바 배경을 더 어둡게
        floats = "dark",   -- 플로팅 윈도우 배경 설정
      },
      -- 테마가 불러와진 후 특정 하이라이트를 수정하고 싶을 때 사용
      on_highlights = function(hl, c)
        -- 예: 검색 결과 색상을 조금 더 눈에 띄게 변경 가능
        -- hl.Search = { bg = c.orange, fg = c.black }
      end,
    },
    config = function(_, opts)
      -- vim.o.background = "dark"
      require("tokyonight").setup(opts)
      -- 실제로 테마를 적용하는 핵심 라인
      vim.cmd([[colorscheme tokyonight]])
    end,
  },
}
