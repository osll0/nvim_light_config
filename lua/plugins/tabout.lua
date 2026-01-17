-- ~/.config/nvim/lua/plugins/tabout.lua
return {
  {
    "abecodes/tabout.nvim",
    event = "InsertEnter",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "hrsh7th/nvim-cmp",
    },
    opts = {
      tabkey = "<Tab>",
      backwards_tabkey = "<S-Tab>",
      act_as_tab = true,        -- 일반 탭 기능 유지
      completion = true,        -- nvim-cmp와 공존
      ignore_beginning = true,  -- 라인 시작에서 인덴트 유지
      enable_backwards = true,
      -- pairs = { {open='"', close='"'}, {open="'", close="'"}, {open="`", close="`"} }, -- 필요시 확장
    },
  },
}

