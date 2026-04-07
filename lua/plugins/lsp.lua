-- ~/.config/nvim/lua/plugins/lsp.lua
return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      -- 1. 공통 Capabilities (자동완성 연동)
      local caps = vim.lsp.protocol.make_client_capabilities()
      local cmp_ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
      if cmp_ok then
        caps = cmp_lsp.default_capabilities(caps)
      end

      -- 2. 공통 On_Attach (키맵 연결)
      local on_attach = function(_, bufnr)
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = "LSP: " .. desc })
        end
        map("n", "gd", vim.lsp.buf.definition, "정의로 이동")
        map("n", "gr", vim.lsp.buf.references, "참조 찾기")
        map("n", "K",  vim.lsp.buf.hover, "정보 보기")
        map("n", "<leader>rn", vim.lsp.buf.rename, "이름 변경")
        map("n", "<leader>ca", vim.lsp.buf.code_action, "코드 액션")
        map("n", "gl", vim.diagnostic.open_float, "에러 상세 보기")
        map("n", "[d", vim.diagnostic.goto_prev, "이전 에러")
        map("n", "]d", vim.diagnostic.goto_next, "다음 에러")
      end

      -- 3. 루트 디렉토리 탐색 헬퍼
      local function get_root_dir(buf, markers)
        local path = vim.api.nvim_buf_get_name(buf)
        local dir = vim.fs.dirname(path)
        local found = vim.fs.find(markers, { upward = true, path = dir })
        return (found[1] and vim.fs.dirname(found[1])) or vim.loop.cwd()
      end

      -- 4. 서버 설정 정의
      local servers = {
        clangd = {
          pattern = { "c", "cpp", "objc", "objcpp" },
          cmd = { "clangd", "--background-index", "--clang-tidy", "--query-driver=/usr/bin/c++" },
          markers = { "compile_commands.json", "compile_flags.txt", ".git", "Makefile" },
        },
        pyright = {
          pattern = { "python" },
          cmd = { "pyright-langserver", "--stdio" },
          markers = { "pyproject.toml", "requirements.txt", ".git" },
          settings = { python = { analysis = { typeCheckingMode = "basic" } } },
        },
        lua_ls = {
          pattern = { "lua" },
          cmd = { "lua-language-server" },
          markers = { ".luarc.json", ".luarc.jsonc", ".git" },
          settings = { Lua = { diagnostics = { globals = { "vim" } }, workspace = { checkThirdParty = false } } },
        },
      }

      -- 5. 오토스타트 실행 (공통 루프)
      local aug = vim.api.nvim_create_augroup("LspStart_Pure", { clear = true })
      for name, config in pairs(servers) do
        vim.api.nvim_create_autocmd("FileType", {
          group = aug,
          pattern = config.pattern,
          callback = function(args)
            if #vim.lsp.get_clients({ bufnr = args.buf, name = name }) > 0 then return end
            local root = get_root_dir(args.buf, config.markers)

            local init_options = nil
            if name == "clangd" then
              init_options = {
                fallbackFlags = { "-std=c++98", "-I" .. root .. "/include" }
              }
            end
            vim.lsp.start({
              name = name,
              cmd = config.cmd,
              root_dir = get_root_dir(args.buf, config.markers),
              capabilities = caps,
              on_attach = on_attach,
              settings = config.settings,
              init_options = init_options,
            })
          end,
        })
      end
    end,
  },
}
