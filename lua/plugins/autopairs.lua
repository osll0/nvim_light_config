-- ~/.config/nvim/lua/plugins/autopairs.lua
return {
  {
    "windwp/nvim-autopairs",
    -- 입력 모드에 들어갈 때 로드 (지연 로딩)
    event = "InsertEnter",
    -- 로직(config)은 cmp.lua에 양보하고, 여기선 설정(opts)만 남깁니다.
    opts = {
      check_ts = true, -- Treesitter 연동 (주석이나 문자열 안에서 오작동 방지)
      ts_config = {
        lua = { "string" }, -- lua 문자열 안에서는 작동 안 함
        javascript = { "template_string" },
      },
      --괄호를 완성한 후 바깥으로 빠르게 나가는 기능 (Alt + e)
      fast_wrap = {
        map = "<M-e>",
        chars = { "{", "[", "(", '"', "'" },
        pattern = [=[[%'%"%)%>%]%]%}%,]]=],
        end_key = "$",
        keys = "qwertyuiopzxcvbnmasdfghjkl",
        check_comma = true,
        highlight = "Search",
        highlight_grey = "Comment",
      },
    },
    -- config 함수를 생략하면 lazy.nvim이 자동으로 setup(opts)를 실행합니다.
  },
}
