local map = vim.keymap.set
local opts = { noremap = true, silent = true }

local function desc_opts(desc_text)
  return vim.tbl_deep_extend("force", opts, { desc = desc_text })
end

-- Leader key 설정
vim.g.mapleader = " "

-- [ 1. 기본 작업 및 파일 관리 ]
map("n", "<leader>w", "<cmd>w<cr>", desc_opts("파일 저장"))
map("n", "<leader>q", "<cmd>q<cr>", desc_opts("종료"))
map("n", "<leader>nh", ":nohlsearch<CR>", desc_opts("검색 강조 끄기"))

-- [ 2. 버퍼 및 윈도우 관리 ]
map("n", "<S-h>", ":bprevious<CR>", desc_opts("이전 버퍼"))
map("n", "<S-l>", ":bnext<CR>", desc_opts("다음 버퍼"))
map("n", "<leader>sv", "<C-w>v", desc_opts("창 세로 분할"))
map("n", "<leader>sh", "<C-w>s", desc_opts("창 가로 분할"))

-- [ 3. 플러그인 공통 ]
map("n", "<leader>ee", ":NvimTreeToggle<CR>", desc_opts("파일 탐색기"))
map("n", "<leader>hh", ":Stdheader<CR>", desc_opts("42 헤더 삽입"))
map("n", "<leader>tt", ":ToggleTerm direction=float<CR>", desc_opts("플로팅 터미널"))
map("n", "<leader>cs", "<cmd>SymbolsOutline<cr>", desc_opts("코드 구조 보기 (Outline)"))

-- [ 4. C++ 디버깅 (DAP) ]
map("n", "<F5>", function() require("dap").continue() end, desc_opts("디버그 시작/계속"))
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, desc_opts("중단점 토글"))
map("n", "<leader>du", function() require("dapui").toggle() end, desc_opts("디버그 UI 토글"))


-- [ 5. C++ 생산성 도구 (무설정/무설치 기반) ]

-- (1) 헤더/소스 스위칭 (Alt + o)
map("n", "<A-o>", function()
  local current_file = vim.fn.expand("%:p")
  local extension = vim.fn.expand("%:e")
  local base_name = vim.fn.expand("%:p:r") -- 경로 + 파일명 (확장자 제외)
  local target_file = ""

  -- 1. 대상 파일 경로 설정
  if extension == "hpp" or extension == "h" then
    target_file = base_name .. ".cpp"
  elseif extension == "cpp" or extension == "c" then
    target_file = base_name .. ".hpp"
  end

  -- 2. 대상 파일이 존재하는지 확인
  if target_file ~= "" and vim.fn.filereadable(target_file) == 0 then
    -- 파일이 없으면 생성할지 물어봄
    local confirm = vim.fn.confirm("파일이 없습니다. 생성할까요?: " .. target_file, "&Yes\n&No")
    if confirm == 1 then
      vim.fn.writefile({}, target_file) -- 빈 파일 생성
      print("🚀 새 파일이 생성되었습니다: " .. target_file)
    else
      return -- 생성 안 하면 중단
    end
  end

  -- 3. 스위칭 실행 (Ouroboros 호출 또는 직접 열기)
  vim.cmd("Ouroboros")
end, desc_opts("헤더/소스 스위칭 (없으면 생성)"))


-- (2) 변수 기반 게터/세터 즉시 생성 (노멀 모드 <leader>cg)
-- 변수 위에서 누르면 파일 내의 'public:' 섹션을 찾아 그 아래에 생성합니다.
map("n", "<leader>gs", function()
  local line = vim.api.nvim_get_current_line()
  local indent = line:match("^(%s*)")
  
  -- 1. 변수 정보 추출
  local type, name = line:match("%s*([%w_:<>*&]+)%s+([%w_]+);")
  if not type or not name then
    print("❌ 변수 선언 줄이 아닙니다.")
    return
  end

  local clean_name = name:gsub("^_+", ""):gsub("_+$", "")
  local func_name = clean_name:gsub("^%l", string.upper)
  local getter = string.format("%s%s Get%s() const;", indent, type, func_name)
  local setter = string.format("%svoid Set%s(%s %s);", indent, func_name, type, clean_name)

  -- 2. 전체 줄 읽기 및 위치 초기화
  local current_row = vim.api.nvim_win_get_cursor(0)[1] -- 1-based
  local all_lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local public_line = -1
  local class_end_line = -1

  -- 3. 현재 커서 기준 '위'로 가장 가까운 클래스 시작점 찾기
  local class_start_line = 1
  for i = current_row, 1, -1 do
    if all_lines[i]:match("^%s*class%s+") or all_lines[i]:match("^%s*struct%s+") then
      class_start_line = i
      break
    end
  end

  -- 4. 현재 커서 기준 '아래'로 가장 가까운 클래스 끝점(};) 찾기
  -- 패턴 설명: 공백 - 닫는중괄호 - 공백 - (세미콜론 있을수도있음) - 공백
  for i = current_row, #all_lines do
    if all_lines[i]:match("^%s*}%s*;?%s*$") then
      class_end_line = i
      break
    end
  end

  -- 5. 클래스 범위 내에서 public: 찾기
  local search_end = (class_end_line ~= -1) and class_end_line or #all_lines
  for i = class_start_line, search_end do
    if all_lines[i]:match("^%s*public:%s*$") then
      public_line = i
      break
    end
  end

  -- 6. 삽입 위치 결정 및 실행
  if public_line ~= -1 then
    -- CASE 1: public: 이 이미 있는 경우 (커서 위/아래 상관없이 해당 섹션에 추가)
    vim.api.nvim_buf_set_lines(0, public_line, public_line, false, { getter, setter })
    print("✅ 기존 public: 섹션에 추가 완료")
  elseif class_end_line ~= -1 then
    -- CASE 2: public: 이 없고 클래스 끝(};)을 찾은 경우
    -- class_end_line은 1-based이므로, -1을 해주면 }; 가 있는 줄의 바로 윗줄(0-based)이 됨
    local lines_to_insert = {
      "",          -- private 멤버와 띄우기 위한 빈 줄
      "public:",   -- 요구사항: indent 없음
      getter,      -- indent 유지
      setter
    }
    vim.api.nvim_buf_set_lines(0, class_end_line - 1, class_end_line - 1, false, lines_to_insert)
    print("✅ 클래스 끝(Line " .. class_end_line .. ") 직전에 public: 생성 완료")
  else
    -- CASE 3: 예외 상황 (클래스 구조를 전혀 찾지 못함)
    vim.api.nvim_buf_set_lines(0, current_row, current_row, false, { "", "public:", getter, setter })
    print("⚠️ 클래스 끝을 찾지 못해 현재 줄 아래에 생성했습니다.")
  end
end, desc_opts("C++ 게터/세터 선언 생성"))

-- (3) 함수 구현부 자동 생성 (비주얼 모드 선택 후 <leader>cf)
map("v", "<leader>gf", function()
  -- 비주얼 모드 선택 범위 가져오기
  local _, csrow, _, _ = unpack(vim.fn.getpos("'<"))
  local _, cerow, _, _ = unpack(vim.fn.getpos("'>"))
  local lines = vim.fn.getline(csrow, cerow)
  if #lines == 0 then return end

  -- 1. 클래스 이름 찾기 (선택 시작 줄부터 위로 탐색)
  local class_name = "ClassName"
  for l = csrow, 1, -1 do
    local line_content = vim.fn.getline(l)
    local match = line_content:match("^%s*class%s+([%w_]+)") or line_content:match("^%s*struct%s+([%w_]+)")
    if match then 
      class_name = match 
      break 
    end
  end

  -- 2. 각 선언 줄을 구현부로 변환
  local implementations = {}
  for _, line in ipairs(lines) do
    -- 앞뒤 공백 및 세미콜론 제거
    local clean = line:gsub("^%s*", ""):gsub("%s*;%s*$", "")
    
    -- 구현부에 필요 없는 키워드 제거 (virtual, static, explicit)
    clean = clean:gsub("virtual%s+", ""):gsub("static%s+", ""):gsub("explicit%s+", "")

    -- 함수 이름 앞에 class_name:: 주입
    -- 패턴: (리턴타입+공백)(함수명)(괄호 이후) -> %1 클래스::%2%3
    -- const 위치까지 보존하기 위해 패턴을 정교화함
    local res = clean:gsub("([%w_:<>*&]+%s+)([%w_~]+)(%s*%(.-%s*.*)", "%1" .. class_name .. "::%2%3")
    
    if res ~= clean then
      table.insert(implementations, "")      -- 함수 간 간격용 빈 줄
      table.insert(implementations, res)     -- 함수 헤더
      table.insert(implementations, "{")     -- 여는 중괄호
      table.insert(implementations, "    ") -- 본문 들여쓰기
      table.insert(implementations, "}")     -- 닫는 중괄호
    end
  end

  -- 3. Ouroboros를 이용한 파일 전환 및 삽입
  vim.cmd("Ouroboros")
  
  -- 파일 전환 시간을 고려한 지연 실행
  vim.defer_fn(function()
    local last_line_idx = vim.api.nvim_buf_line_count(0)
    vim.api.nvim_buf_set_lines(0, last_line_idx, last_line_idx, false, implementations)
    
    -- 커서를 마지막에 생성된 함수의 본문(들여쓰기 된 곳)으로 이동
    local final_line_count = vim.api.nvim_buf_line_count(0)
    vim.api.nvim_win_set_cursor(0, {final_line_count - 1, 4})
    print("✅ " .. class_name .. "의 구현부 생성 완료")
  end, 150)
end, desc_opts("C++ 구현부(.cpp) 자동 생성"))

-- (4) LuaSnip 제어 (Tab 키로 스니펫 확장)
local ls_status, ls = pcall(require, "luasnip")
if ls_status then
  map({"i", "s"}, "<Tab>", function()
    if ls.expand_or_jumpable() then ls.expand_or_jump() else return "<Tab>" end
  end, { silent = true, expr = true })
  map({"i", "s"}, "<S-Tab>", function() if ls.jumpable(-1) then ls.jump(-1) end end, { silent = true })
end

-- (5) LSP 코드 액션 (지능형 분석 대안)
map("n", "<leader>ca", vim.lsp.buf.code_action, desc_opts("LSP 코드 액션"))
