-- ~/.config/nvim/lua/plugins/cpp.lua
return {
  -- 1. Clangd 확장 (v0.12.0 네이티브 힌트와 충돌 방지)
  {
    "p00f/clangd_extensions.nvim",
    lazy = true,
    opts = {
      inlay_hints = { inline = false }, -- 네이티브 힌트를 사용하므로 중복 방지
    },
  },

  -- 2. 디버깅 (DAP)
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")
      dapui.setup()
      require("nvim-dap-virtual-text").setup()

      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = vim.fn.stdpath("data") .. "/mason/bin/codelldb", -- mason/bin 경로 사용
          args = { "--port", "${port}" },
        },
      }

      dap.configurations.cpp = {
        {
          name = "Launch",
          type = "codelldb",
          request = "launch",
          program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          args = {},
        },
      }

      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
    end,
  },

  -- 3. 코드 구조 보기
  {
    "simrat39/symbols-outline.nvim",
    cmd = "SymbolsOutline",
    config = true,
  },

  -- 4. 헤더/소스 스위칭 (ouroboros)
  {
    "jakemason/ouroboros.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    ft = { "c", "cpp" },
  },

  -- 5. 리팩토링 도구
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
    config = function() require("refactoring").setup() end,
  },

  -- 6. 스니펫 엔진 (통합 및 최적화)
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      local ls = require("luasnip")
      ls.config.set_config({
        history = true,
        updateevents = "TextChanged,TextChangedI",
      })

      local s = ls.snippet
      local f = ls.function_node
      local i = ls.insert_node
      local fmt = require("luasnip.extras.fmt").fmt

      ls.add_snippets("cpp", {
        -- (1) 게터/세터 자동 생성 (Trigger: gs)
        s("gs", fmt(
          [[
          {} get{}() const {{ return _{}; }}
          void set{}({} val) {{ _{} = val; }}
          ]],
          {
            i(1, "int"),
            f(function(args) return args[1][1]:gsub("^%l", string.upper) end, {2}),
            i(2, "name"),
            f(function(args) return args[1][1]:gsub("^%l", string.upper) end, {2}),
            f(function(args) return args[1][1] end, {1}),
            f(function(args) return args[1][1] end, {2}),
          }
        )),

        -- (2) 42Seoul Orthodox Canonical Form (Trigger: class42)
        s("class42", fmt(
          [[
          class {}
          {{
          public:
              {}();
              {}(const {}& other);
              {}& operator=(const {}& other);
              ~{}();

          private:
              {}
          }};
          ]],
          {
            i(1, "ClassName"),
            f(function(args) return args[1][1] end, {1}),
            f(function(args) return args[1][1] end, {1}), f(function(args) return args[1][1] end, {1}),
            f(function(args) return args[1][1] end, {1}), f(function(args) return args[1][1] end, {1}),
            f(function(args) return args[1][1] end, {1}),
            i(0, "/* data */")
          }
        )),
      })
      
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
}
