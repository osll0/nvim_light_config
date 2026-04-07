-- ~/.config/nvim/lua/plugins/mason.lua
return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
    },
    -- 핵심: 단순 설정은 opts에 넣으면 lazy.nvim이 알아서 setup() 해줍니다.
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
    config = function(_, opts)
      -- 1. Mason 본체 설정
      require("mason").setup(opts)

      -- 2. LSP 서버 설치 보장 설정
      require("mason-lspconfig").setup({
        -- lsp.lua에서 사용하는 서버들과 이름을 일치시킵니다.
        ensure_installed = { 
          "clangd", 
          -- "pyright", 
          "lua_ls" 
        },
        -- 필요시 자동으로 설치 시도
        automatic_installation = true,
      })
    end,
  },
}
