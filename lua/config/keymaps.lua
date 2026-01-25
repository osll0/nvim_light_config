local map = vim.keymap.set
local opts = { noremap = true, silent = true }

local function desc_opts(desc_text)
  return vim.tbl_deep_extend("force", opts, { desc = desc_text })
end

-- [ 1. 기본 작업 및 파일 관리 ]
map("n", "<leader>w", "<cmd>w<cr>", desc_opts("파일 저장"))
map("n", "<leader>q", "<cmd>q<cr>", desc_opts("종료"))
map("n", "<leader>nh", "<cmd>nohlsearch<cr>", desc_opts("검색 강조 끄기"))

-- [ 2. 창 분할 ]
map("n", "<leader>sv", "<C-w>v", desc_opts("창 세로 분할"))
map("n", "<leader>sh", "<C-w>s", desc_opts("창 가로 분할"))

-- [ 3. 버퍼 관리 ]
map("n", "<leader>bd", "<cmd>bdelete<cr>", desc_opts("현재 버퍼 닫기"))

-- [ 4. 키맵 확인/도움말 ] (새로 추가)
-- Telescope로 전체 키맵 검색
map("n", "<leader>fk", "<cmd>Telescope keymaps<cr>", desc_opts("키맵 전체 검색"))
-- 현재 상태에서 사용 가능한 Which-Key 팝업 강제 호출
map("n", "<leader>?", function()
  require("which-key").show({ global = false })
end, desc_opts("현재 사용 가능 키맵 보기"))

-- [ 5. 42 특화 및 개발 도구 ]
map("n", "<leader>hh", "<cmd>Stdheader<cr>", desc_opts("42 헤더 삽입"))
map("n", "<leader>cs", "<cmd>SymbolsOutline<cr>", desc_opts("코드 구조 보기 (Outline)"))

-- [ 버퍼 이동 참고 ] 
-- <S-h>, <S-l>은 plugins/ui.lua (Bufferline) 설정에 있는 것을 사용하는 것이 
-- 관리가 더 편하므로 여기서는 주석 처리하거나 삭제 상태를 유지합니다.
