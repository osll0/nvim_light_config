-- ~/.config/nvim/lua/plugins/ui.lua
return {
  -- 1) NvimTree: 파일 탐색기
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "탐색기 토글" },
    },
    opts = {
      hijack_netrw = true,
      sync_root_with_cwd = true,
      view = { 
        width = 35,
        relativenumber = true, -- 탐색기에서도 상대 라인 번호 사용 (이동 편리)
      },
      renderer = {
        highlight_git = true,
        indent_markers = { enable = true }, -- 폴더 계층 구조 시각화
        icons = {
          glyphs = {
            git = {
              unstaged = "✗",
              staged = "✓",
              unmerged = "",
              renamed = "➜",
              untracked = "★",
              deleted = "",
              ignored = "◌",
            },
          },
        },
      },
      filters = { custom = { "^.git$" } },
    },
  },

  -- 2) Bufferline: 상단 탭 바
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    keys = {
      { "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "이전 버퍼" },
      { "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "다음 버퍼" },
      { "[b", "<cmd>BufferLineCyclePrev<cr>", desc = "이전 버퍼" },
      { "]b", "<cmd>BufferLineCycleNext<cr>", desc = "다음 버퍼" },
      { "<leader>bp", "<cmd>BufferLinePick<cr>", desc = "버퍼 선택 이동" },
      { "<leader>bc", "<cmd>BufferLinePickClose<cr>", desc = "버퍼 선택 닫기" },
    },
    opts = {
      options = {
        mode = "buffers",
        diagnostics = "nvim_lsp",
        separator_style = "slant",
        always_show_bufferline = true,
        show_buffer_close_icons = false,
        offsets = {
          {
            filetype = "NvimTree",
            text = "FILE EXPLORER",
            text_align = "center",
            separator = true,
          },
        },
      },
    },
  },

  -- 3) ToggleTerm: 터미널 관리
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { [[<C-\>]], "<cmd>ToggleTerm<cr>", desc = "터미널 토글" },
      { "<leader>tt", "<cmd>ToggleTerm direction=float<cr>", desc = "플로팅 터미널" },
      { "<leader>ts", "<cmd>ToggleTerm size=12 direction=horizontal<cr>", desc = "수평 분할 터미널" },
      { "<leader>tv", "<cmd>ToggleTerm size=60 direction=vertical<cr>", desc = "수직 분할 터미널" },
    },
    opts = {
      size = 15,
      open_mapping = [[<C-\>]],
      shade_terminals = true,
      direction = "float",
      float_opts = { border = "rounded" },
      -- 터미널이 열릴 때 자동으로 터미널 모드(Insert)로 진입
      start_in_insert = true,
      insert_mappings = true,
      terminal_mappings = true,
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      -- 터미널 모드 전용 키맵 (ESC 대신 jk로 탈출 등)
      function _G.set_terminal_keymaps()
        local t_opts = { buffer = 0 }
        vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], t_opts)
        vim.keymap.set('t', 'jk', [[<C-\><C-n>]], t_opts)
        vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-w>h]], t_opts)
        vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], t_opts)
        vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], t_opts)
        vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-w>l]], t_opts)
      end

      -- 터미널이 열릴 때만 위 키맵 적용
      vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')
    end,
  },
}
