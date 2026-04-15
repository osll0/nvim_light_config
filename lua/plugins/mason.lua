-- ~/.config/nvim/lua/plugins/mason.lua
return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim", -- 추가 도구 자동 설치용
    },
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

      -- 2. LSP 서버 설치 보장 (mason-lspconfig)
      require("mason-lspconfig").setup({
        ensure_installed = { 
          "clangd", 
          -- "pyright", 
          "lua_ls" 
        },
        automatic_installation = true,
      })

      -- 3. 기타 도구(DAP, Formatter 등) 설치 보장
      require("mason-tool-installer").setup({
        ensure_installed = {
          "codelldb",      -- C++ 디버거
          "clang-format",  -- C++ 포맷터 (Conform 연동)
          "stylua",        -- Lua 포맷터 (Conform 연동)
        },
        auto_update = true,
        run_on_start = true,
      })
    end,
  },
}
