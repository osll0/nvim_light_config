-- ~/.config/nvim/ftplugin/cpp.lua
local map = vim.keymap.set
local cpp = require("features.cpp")
local opts = { noremap = true, silent = true, buffer = true }

local function desc(text)
  return vim.tbl_deep_extend("force", opts, { desc = text })
end

-- C++ 생산성 도구 연결
map("n", "<A-o>", cpp.switch_header_source, desc("헤더/소스 스위칭"))
map("n", "<leader>gs", cpp.generate_getter_setter, desc("게터/세터 선언 생성"))
map("n", "<leader>gf", cpp.generate_implementation, desc("구현부(.cpp) 자동 생성"))

-- 디버깅 (DAP)
map("n", "<F5>", function() require("dap").continue() end, desc("디버그 시작/계속"))
map("n", "<F10>", function() require("dap").step_over() end, desc("다음 줄 실행"))
map("n", "<F11>", function() require("dap").step_into() end, desc("함수 내부로"))
map("n", "<F12>", function() require("dap").step_out() end, desc("함수 밖으로"))

map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, desc("중단점 토글"))
map("n", "<leader>dB", function()
  require("dap").set_breakpoint(vim.fn.input("조건: "))
end, desc("조건부 중단점"))

map("n", "<leader>du", function() require("dapui").toggle() end, desc("디버그 UI 토글"))
map("n", "<leader>dp", function() require("dap").repl.open() end, desc("DAP REPL"))
map("n", "<leader>dr", function() require("dap").run_last() end, desc("마지막 실행"))
map("n", "<leader>dq", function() require("dap").terminate() end, desc("디버그 종료"))

-- Clangd 전용 확장 기능
map("n", "<leader>ct", "<cmd>ClangdTypeHierarchy<cr>", { buffer = true, desc = "Type Hierarchy" })
map("n", "<leader>cs", "<cmd>ClangdSymbolInfo<cr>", { buffer = true, desc = "Symbol Info" })
map("n", "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", { buffer = true, desc = "Switch Header/Source (Clangd)" })
