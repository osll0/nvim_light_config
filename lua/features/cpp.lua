local M = {}

-- 1.헤더/소스 스위칭 (include <-> src, 없으면 생성)
function M.switch_header_source()
  local current = vim.fn.expand("%:p")
  local target

  -- include -> src
  if current:match("/include/") then
    target = current
      :gsub("/include/", "/src/")
      :gsub("%.hpp$", ".cpp")
      :gsub("%.h$", ".cpp")

  -- src -> include
  elseif current:match("/src/") then
    target = current
      :gsub("/src/", "/include/")
      :gsub("%.cpp$", ".hpp")

  else
    vim.notify("include/src 구조가 아닙니다", vim.log.levels.WARN)
    return
  end

  -- 타겟 파일이 없으면 생성
  if vim.fn.filereadable(target) == 0 then
    local choice = vim.fn.confirm(
      "파일이 없습니다. 생성할까요?\n" .. target,
      "&Yes\n&No"
    )
    if choice ~= 1 then
      return
    end

    -- 디렉토리 없으면 생성
    vim.fn.mkdir(vim.fn.fnamemodify(target, ":h"), "p")
    vim.fn.writefile({}, target)
  end

  -- 직접 열기
  vim.cmd("edit " .. target)
end

-- -- 1. 헤더/소스 스위칭 (없으면 생성)
-- function M.switch_header_source()
  -- local current_file = vim.fn.expand("%:p")
  -- local extension = vim.fn.expand("%:e")
  -- local base_name = vim.fn.expand("%:p:r")
  -- local target_file = ""
  --
  -- if extension == "hpp" or extension == "h" then
  --   target_file = base_name .. ".cpp"
  -- elseif extension == "cpp" or extension == "c" then
  --   target_file = base_name .. ".hpp"
  -- end
  --
  -- if target_file ~= "" and vim.fn.filereadable(target_file) == 0 then
  --   if vim.fn.confirm("파일이 없습니다. 생성할까요?: " .. target_file, "&Yes\n&No") == 1 then
  --     vim.fn.writefile({}, target_file)
  --     print("🚀 새 파일 생성됨: " .. target_file)
  --   else
  --     return
  --   end
  -- end
  -- vim.cmd("Ouroboros")
-- end

-- 2. Getter/Setter 생성
function M.generate_getter_setter()
  local line = vim.api.nvim_get_current_line()
  local indent = line:match("^(%s*)")
  local type, name = line:match("%s*([%w_:<>*&]+)%s+([%w_]+);")

  if not type or not name then
    print("❌ 변수 선언 줄이 아닙니다.")
    return
  end

  local clean_name = name:gsub("^_+", ""):gsub("_+$", "")
  local func_name = clean_name:gsub("^%l", string.upper)
  local getter = string.format("%s%s get%s() const;", indent, type, func_name)
  local setter = string.format("%svoid set%s(%s %s);", indent, func_name, type, clean_name)

  local current_row = vim.api.nvim_win_get_cursor(0)[1]
  local all_lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local public_line = -1
  local class_end_line = -1

  -- 클래스 범위 탐색 로직 (기존 소스 유지)
  for i = current_row, #all_lines do
    if all_lines[i]:match("^%s*}%s*;?%s*$") then class_end_line = i; break end
  end
  
  -- public: 탐색
  local search_end = (class_end_line ~= -1) and class_end_line or #all_lines
  for i = 1, search_end do -- 단순화: 위에서부터 찾거나 현재 위치 기준 위로 찾는 것이 더 정확할 수 있음
      if all_lines[i]:match("^%s*public:%s*$") then public_line = i end -- 마지막 public 찾기
  end

  -- 삽입
  if public_line ~= -1 then
    vim.api.nvim_buf_set_lines(0, public_line, public_line, false, { getter, setter })
  elseif class_end_line ~= -1 then
    local lines = { "", "public:", getter, setter }
    vim.api.nvim_buf_set_lines(0, class_end_line - 1, class_end_line - 1, false, lines)
  else
    vim.api.nvim_buf_set_lines(0, current_row, current_row, false, { "", "public:", getter, setter })
  end
end

-- 3. 함수 구현부 생성(normal mode)
function M.generate_implementation()
  local line = vim.api.nvim_get_current_line()
  if not line or line == "" then return end

  -- 클래스 이름 탐색
  local class_name = "ClassName"
  local cur = vim.api.nvim_win_get_cursor(0)[1]
  for l = cur, 1, -1 do
    local content = vim.fn.getline(l)
    local m = content:match("^%s*class%s+([%w_]+)")
      or content:match("^%s*struct%s+([%w_]+)")
    if m then class_name = m; break end
  end

  -- 선언부 정제 및 const/noexcept 추출
  local clean = line:gsub("^%s*", ""):gsub("%s*;%s*$", "")
  -- 구현부에도 유지되어야 할 한정자(const, noexcept) 추출
  local suffix = ""
  if clean:match("%)%s*const") then suffix = suffix .. " const" end
  if clean:match("%)%s*noexcept") then suffix = suffix .. " noexcept" end
  -- 선언부 전용 키워드 제거
  clean = clean
    :gsub("^virtual%s+", "")
    :gsub("^static%s+", "")
    :gsub("^explicit%s+", "")
    :gsub("^friend%s+", "")
    :gsub("%s+override%s*$", "")
    :gsub("%s+final%s*$", "")
    :gsub("%s*=%s*0%s*$", "")
    :gsub("%s+const%s*$", "")
    :gsub("%s+noexcept%s*$", "")

  -- 함수 이름과 타입 분리 및 스코프 추가
  local res
  local args_start = clean:find("%b()$")
  if not args_start then
    vim.notify("함수 선언 형식을 찾을 수 없습니다.", vim.log.levels.WARN)
    return
  end

  local pre_args = clean:sub(1, args_start - 1):gsub("%s*$", "")
  local args = clean:sub(args_start)
  local func_name
  if pre_args:match("operator.*$") then
    func_name = pre_args:match("(operator.*)$")
  else
    func_name = pre_args:match("([%w_~]+)$")
  end
  if not func_name then
    vim.notify("함수 이름을 추출할 수 없습니다.", vim.log.levels.WARN)
    return
  end
  local return_type = pre_args:sub(1, -#func_name - 1):gsub("%s*$", "")
  if return_type == "" then
    -- 생성자/소멸자 케이스
    res = string.format("%s::%s%s%s", class_name, func_name, args, suffix)
  else
    -- 타입 마지막 문자가 알파벳, 숫자면 공백 추가, 아니면 (&, *) 그냥 붙임
    -- 일반 함수 케이스
    local sep = return_type:match("[%w_]$") and " " or ""
    res = string.format("%s%s%s::%s%s%s", return_type, sep, class_name, func_name, args, suffix)
  end

  -- 소스 파일로 전환 (동기)
  M.switch_header_source()

  -- 현재 버퍼에 삽입
  local buf = vim.api.nvim_get_current_buf()
  local last = vim.api.nvim_buf_line_count(buf)

  local impl
  if return_type == "" and not func_name:match("^~") then
		-- [생성자 케이스]: 초기화 리스트
    impl = {
      "",
      res,
      "\t: {",
      "}",
    }
    cursor_pos = { last + 3, 4}
  else
		-- [일반 함수 케이스] 
    impl = {
      "",
      res .. " {",
      "\t",
      "}",
    }
    cursor_pos = { last + 3, 1}
  end

  vim.api.nvim_buf_set_lines(buf, last, last, false, impl)
  -- 커서를 {} 내부로 이동 (indent 4칸)
  vim.api.nvim_win_set_cursor(0, { last + 3, 1 })
end

return M
