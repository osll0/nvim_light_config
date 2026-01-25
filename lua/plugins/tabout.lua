-- ~/.config/nvim/lua/plugins/tabout.lua
return {
  {
    "abecodes/tabout.nvim",
    -- 반드시 nvim-cmp가 먼저 로드된 후 tabout이 설정되어야 키맵이 꼬이지 않습니다.
    event = "InsertEnter",
    after = { "nvim-cmp" }, 
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "hrsh7th/nvim-cmp",
    },
    opts = {
      tabkey = "<Tab>",
      backwards_tabkey = "<S-Tab>",
      act_as_tab = true,        -- 자동완성 창이 없을 때 일반 Tab으로 동작
      completion = true,        -- nvim-cmp와 연동 모드 활성화
      ignore_beginning = true,  -- 줄 시작 부분의 탭은 인덴트로 인식
      tabouts = {
        { open = "'", close = "'" },
        { open = '"', close = '"' },
        { open = "`", close = "`" },
        { open = "(", close = ")" },
        { open = "[", close = "]" },
        { open = "{", close = "}" },
      },
    },
    -- config를 생략해도 lazy.nvim이 setup(opts)를 잘 수행합니다.
  },
}
