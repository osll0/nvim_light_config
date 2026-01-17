-- ~/.config/nvim/lua/plugins/lsp.lua
return {
  {
    -- 플러그인은 설치만 사용; framework 테이블(require('lspconfig'))은 쓰지 않음
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      -- === 공통 capabilities / on_attach ===
      local caps = vim.lsp.protocol.make_client_capabilities()
      pcall(function()
        caps = require("cmp_nvim_lsp").default_capabilities(caps)
      end)

      local on_attach = function(_, bufnr)
        local map = function(mode, lhs, rhs)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true })
        end
        map("n", "gd", vim.lsp.buf.definition)
        map("n", "K",  vim.lsp.buf.hover)
        map("n", "gr", vim.lsp.buf.references)
        map("n", "<leader>rn", vim.lsp.buf.rename)
        map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        -- Diagnostics
        map("n", "gl", vim.diagnostic.open_float, opts) -- 현재 줄 에러 메시지 보기
        map("n", "[d", vim.diagnostic.goto_prev, opts) -- 이전 에러로 이동
        map("n", "]d", vim.diagnostic.goto_next, opts) -- 다음 에러로 이동
        map("n", "<leader>Q", vim.diagnostic.setloclist, opts) -- 전체 에러 목록 열기
      end

      -- === 루트 탐색 ===
      local function root_dir_for(buf, markers)
        local path = vim.api.nvim_buf_get_name(buf)
        local dir  = vim.fs.dirname(path)
        local found = vim.fs.find(markers or { ".git" }, { upward = true, path = dir })
        return (found[1] and vim.fs.dirname(found[1])) or vim.loop.cwd()
      end

      -- === 서버별 베이스 옵션(공유 테이블; 수정 금지) ===
      local base = {
        clangd = {
          name = "clangd",
          cmd = { "clangd", "--background-index", "--clang-tidy" },
          filetypes = { "c", "cpp", "objc", "objcpp" },
          capabilities = caps,
          on_attach = on_attach,
        },
        pyright = {
          name = "pyright",
          cmd = { "pyright-langserver", "--stdio" },
          filetypes = { "python" },
          capabilities = caps,
          on_attach = on_attach,
          settings = { python = { analysis = { typeCheckingMode = "basic" } } },
        },
        lua_ls = {
          name = "lua_ls",
          cmd = { "lua-language-server" },
          filetypes = { "lua" },
          capabilities = caps,
          on_attach = on_attach,
          settings = {
            Lua = {
              diagnostics = { globals = { "vim" } },
              workspace = { checkThirdParty = false },
              telemetry = { enable = false },
            },
          },
        },
      }

      -- === 오토스타트 (vim.lsp.start 만 사용; vim.lsp.config/lspconfig 사용 안 함) ===
      local aug = vim.api.nvim_create_augroup("LspAutostart_pure_v11", { clear = true })

      -- C/C++
      vim.api.nvim_create_autocmd("FileType", {
        group = aug,
        pattern = { "c", "cpp", "objc", "objcpp" },
        callback = function(args)
          if #vim.lsp.get_clients({ bufnr = args.buf, name = "clangd" }) > 0 then return end
          local cfg = vim.tbl_deep_extend("force", {}, base.clangd, {
            root_dir = root_dir_for(args.buf, { "compile_commands.json", "compile_flags.txt", ".git" }),
          })
          vim.lsp.start(cfg)
        end,
      })

      -- Python
      vim.api.nvim_create_autocmd("FileType", {
        group = aug,
        pattern = { "python" },
        callback = function(args)
          if #vim.lsp.get_clients({ bufnr = args.buf, name = "pyright" }) > 0 then return end
          local cfg = vim.tbl_deep_extend("force", {}, base.pyright, {
            root_dir = root_dir_for(args.buf, { "pyproject.toml", "requirements.txt", ".git" }),
          })
          vim.lsp.start(cfg)
        end,
      })

      -- Lua
      vim.api.nvim_create_autocmd("FileType", {
        group = aug,
        pattern = { "lua" },
        callback = function(args)
          if #vim.lsp.get_clients({ bufnr = args.buf, name = "lua_ls" }) > 0 then return end
          local cfg = vim.tbl_deep_extend("force", {}, base.lua_ls, {
            root_dir = root_dir_for(args.buf, { ".luarc.json", ".luarc.jsonc", ".git" }),
          })
          vim.lsp.start(cfg)
        end,
      })
    end,
  },
}

