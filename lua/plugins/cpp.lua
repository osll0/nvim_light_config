return {
  -- 1. Clangd 확장
  {
    "p00f/clangd_extensions.nvim",
    lazy = true,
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

      -- codelldb adapter (Mason)
      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = vim.fn.stdpath("data")
            .. "/mason/packages/codelldb/extension/adapter/codelldb",
          args = { "--port", "${port}" },
        },
      }

      dap.configurations.cpp = {
        {
          name = "Launch",
          type = "codelldb",
          request = "launch",
          program = function()
            return vim.fn.input(
              "Path to executable: ",
              vim.fn.getcwd() .. "/",
              "file"
            )
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          args = {},
        },
      }

      -- dap.adapters.lldb = {
      --   type = "executable",
      --   command = "/usr/bin/lldb-vscode", -- 시스템 환경에 따라 lldb-dap 등으로 변경 필요할 수 있음
      --   name = "lldb",
      -- }

      -- dap.configurations.cpp = {
      --   {
      --     name = "Launch",
      --     type = "lldb",
      --     request = "launch",
      --     program = function()
      --       return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
      --     end,
      --     cwd = "${workspaceFolder}",
      --     stopOnEntry = false,
      --     args = {},
      --   },
      -- }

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

  -- 4. 헤더/소스 스위칭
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

  -- 2. 무조건 동작하는 코드 생성기 (LuaSnip)
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    dependencies = { "rafamadriz/friendly-snippets" }, -- 기본 스니펫 모음
    config = function()
      local ls = require("luasnip")
      -- 확장 키 설정 (탭 키로 다음 빈칸 이동)
      ls.config.set_config({
        history = true,
        updateevents = "TextChanged,TextChangedI",
      })

      -- [ C++ 전용 강력한 커스텀 스니펫 정의 ]
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node
      local f = ls.function_node
      local fmt = require("luasnip.extras.fmt").fmt

      ls.add_snippets("cpp", {
        -- (1) 게터/세터 자동 생성 (Trigger: gs)
        -- 사용법: gs 입력 후 Tab -> 타입 입력 -> Tab -> 변수명 입력 -> 끝
        s("gs", fmt(
          [[
          {} get{}() const {{ return _{}; }}
          void set{}({} val) {{ _{} = val; }}
          ]],
          {
            i(1, "int"), -- 자료형
            f(function(args) -- 변수명 첫글자 대문자로 변환 (getValue)
              return args[1][1]:gsub("^%l", string.upper)
            end, {2}),
            i(2, "name"), -- 변수명 (내부적으로 _name으로 가정)
            f(function(args) return args[1][1]:gsub("^%l", string.upper) end, {2}),
            f(function(args) return args[1][1] end, {1}), -- 자료형 반복
            f(function(args) return args[1][1] end, {2}), -- 변수명 반복
          }
        )),

        -- (2) 42Seoul 스타일 클래스 폼 (Trigger: class42)
        -- 사용법: class42 입력 후 Tab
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
              /* data */
          }};
          ]],
          {
            i(1, "ClassName"),
            f(function(args) return args[1][1] end, {1}), -- 기본 생성자
            f(function(args) return args[1][1] end, {1}), -- 복사 생성자
            f(function(args) return args[1][1] end, {1}),
            f(function(args) return args[1][1] end, {1}), -- 대입 연산자
            f(function(args) return args[1][1] end, {1}),
            f(function(args) return args[1][1] end, {1}), -- 소멸자
          }
        )),
      })
      
      -- VSCode 스타일 스니펫 로드 (선택 사항)
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },

-- 4. 무조건 동작하는 스니펫 엔진 (42서울 전용 틀만 남김)
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    config = function()
      local ls = require("luasnip")
      local s = ls.snippet
      local f = ls.function_node
      local fmt = require("luasnip.extras.fmt").fmt
      local i = ls.insert_node

      ls.add_snippets("cpp", {
        -- 42서울 필수: Orthodox Canonical Form 스니펫만 남겨둠 (Trigger: class42)
        s("class42", fmt([[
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
        ]], {
          i(1, "ClassName"),
          f(function(args) return args[1][1] end, {1}),
          f(function(args) return args[1][1] end, {1}), f(function(args) return args[1][1] end, {1}),
          f(function(args) return args[1][1] end, {1}), f(function(args) return args[1][1] end, {1}),
          f(function(args) return args[1][1] end, {1}),
          i(0)
        })),
      })
    end,
  },
}
