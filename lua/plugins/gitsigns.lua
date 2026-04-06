-- ~/.config/nvim/lua/plugins/gitsigns.lua
return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      -- 좌측 표시 기호 설정
      signs = {
        add          = { text = "┃" },
        change       = { text = "┃" },
        delete       = { text = "_" },
        topdelete    = { text = "‾" },
        changedelete = { text = "~" },
        untracked    = { text = "┆" },
      },
      -- 실시간 라인 블레임 (커서가 있는 줄의 마지막 수정 정보 표시)
      current_line_blame = true,
      current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol", -- 줄 끝에 표시
        delay = 500,
      },
      
      -- 키맵 설정 (LSP의 on_attach와 유사한 방식)
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns

        local function map(mode, l, r, opts)
          opts = opts or {}
          opts.buffer = bufnr
          vim.keymap.set(mode, l, r, opts)
        end

        -- 1) 이동 (Hunk 사이를 점프)
        map("n", "]c", function()
          if vim.wo.diff then return "]c" end
          vim.schedule(function() gs.next_hunk() end)
          return "<Ignore>"
        end, { expr = true, desc = "다음 변경점(Hunk)" })

        map("n", "[c", function()
          if vim.wo.diff then return "[c" end
          vim.schedule(function() gs.prev_hunk() end)
          return "<Ignore>"
        end, { expr = true, desc = "이전 변경점(Hunk)" })

        -- 2) 액션 (VCS 그룹으로 Which-Key 연동 예정)
        map("n", "<leader>vs", gs.stage_hunk, { desc = "변경점 스테이징 (Stage)" })
        map("n", "<leader>vr", gs.reset_hunk, { desc = "변경점 되돌리기 (Reset)" })
        map("n", "<leader>vp", gs.preview_hunk, { desc = "변경점 미리보기 (Preview)" })
        map("n", "<leader>vb", function() gs.blame_line{full=true} end, { desc = "이 줄의 수정 이력 (Blame)" })
        map("n", "<leader>vd", gs.diffthis, { desc = "변경점 비교 (Diff)" })
      end
    },
  },
}
