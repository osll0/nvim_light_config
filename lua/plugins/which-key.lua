-- ~/.config/nvim/lua/plugins/which-key.lua
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300
  end,
  opts = {
    spec = {
      -- 1. Code/LSP 그룹
      { "<leader>c", group = "Code/LSP", icon = "󰘦 " },
      { "<leader>ca", desc = "코드 액션" },
      { "<leader>cf", desc = "코드 포맷팅 (정렬)" },
      { "<leader>cs", desc = "코드 구조 (Outline)" },
      { "<leader>rn", desc = "이름 변경 (Rename)" },
      { "<leader>ch", desc = "헤더/소스 전환 (Clangd)" },
      { "<leader>ct", desc = "타입 계층 구조" },

      -- 2. Find/Search 그룹
      { "<leader>f", group = "Find/Search", icon = " " },
      { "<leader>ff", desc = "파일 찾기" },
      { "<leader>fg", desc = "Git 파일 찾기" },
      { "<leader>fr", desc = "최근 파일" },
      { "<leader>fb", desc = "버퍼 찾기" },
      { "<leader>fh", desc = "도움말 검색" },
      { "<leader>fk", desc = "키맵 전체 검색" },

      -- 3. Buffer 그룹
      { "<leader>b", group = "Buffer", icon = "󰓩 " },
      { "<leader>bp", desc = "버퍼 선택 이동 (Pick)" },
      { "<leader>bc", desc = "버퍼 선택 닫기" },
      { "<leader>bd", desc = "현재 버퍼 닫기" },

      -- 4. Terminal 그룹
      { "<leader>t", group = "Terminal", icon = "󰆍 " },
      { "<leader>tt", desc = "플로팅 터미널" },
      { "<leader>ts", desc = "수평 분할 터미널" },
      { "<leader>tv", desc = "수직 분할 터미널" },

      -- 5. Search/Window 그룹
      { "<leader>s", group = "Search/Window", icon = "󰭎 " },
      { "<leader>sg", desc = "Grep (전체 검색)" },
      { "<leader>sv", desc = "창 세로 분할" },
      { "<leader>sh", desc = "창 가로 분할" },

      -- 6. Debug (DAP) 그룹
      { "<leader>d", group = "Debug", icon = " " },
      { "<leader>db", desc = "중단점 토글" },
      { "<leader>dB", desc = "조건부 중단점" },
      { "<leader>du", desc = "디버그 UI 토글" },
      { "<leader>dp", desc = "DAP REPL 열기" },
      { "<leader>dr", desc = "마지막 디버그 재실행" },
      { "<leader>dq", desc = "디버그 종료" },

      -- 7. Generate (C++ 전용) 그룹
      { "<leader>g", group = "Generate", icon = "󰒓 " },
      { "<leader>gs", desc = "게터/세터 선언 생성" },
      { "<leader>gf", desc = "구현부(.cpp) 자동 생성" },

      -- 8. 42 Header 그룹
      { "<leader>h", group = "42 Header", icon = "󰗀 " },
      { "<leader>hh", desc = "42 헤더 삽입" },

      -- 9. No Highlight 그룹
      { "<leader>n", group = "No Highlight", icon = "󰸢 " },
      { "<leader>nh", desc = "검색 강조 끄기" },

      -- 10. Version Control (Git) 그룹
      { "<leader>v", group = "Version Control (Git)", icon = "󰊢 " },
      { "<leader>vs", desc = "변경점 스테이징 (Stage)" },
      { "<leader>vr", desc = "변경점 되돌리기 (Reset)" },
      { "<leader>vp", desc = "변경점 미리보기 (Preview)" },
      { "<leader>vb", desc = "라인 블레임 (Blame)" },
      { "<leader>vd", desc = "현재 변경 비교 (Diff)" },

      -- 11. 단축키 (Leader 바로 뒤)
      { "<leader>e", desc = "파일 탐색기 토글 (NvimTree)" },
      { "<leader>o", desc = "파일 편집 탐색기 (Oil.nvim)" },
      { "<leader>q", desc = "종료" },
      { "<leader>w", desc = "파일 저장" },
      { "<leader>?", desc = "현재 사용 가능 키맵 보기" },

      -- 11. 접두사 그룹 (Leader 없이 사용하는 키들)
      { "g", group = "Goto/LSP" },
      { "gd", desc = "정의로 이동" },
      { "gr", desc = "참조 찾기" },
      { "gl", desc = "에러 상세 보기" },
      { "K",  desc = "LSP 정보 보기" },
      
      { "[", group = "Prev/Jump" },
      { "[d", desc = "이전 에러" },
      { "[b", desc = "이전 버퍼" },

      { "]", group = "Next/Jump" },
      { "]d", desc = "다음 에러" },
      { "]b", desc = "다음 버퍼" },

      -- 12. 기능 키
      { "<F5>",  desc = "디버그 시작/계속" },
      { "<F10>", desc = "다음 줄 실행 (Step Over)" },
      { "<F11>", desc = "함수 내부로 (Step Into)" },
      { "<F12>", desc = "함수 밖으로 (Step Out)" },

      -- 13. Markdown 그룹
      { "<leader>m", group = "Markdown", icon = "󰍔 " },
      -- render-markdown.nvim
      { "<leader>mr", desc = "Markdown 렌더 토글" },
    },
  },
}
