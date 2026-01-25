-- ~/.config/nvim/lua/plugins/telescope.lua
return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    -- 키맵을 누르는 순간 플러그인 로드
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "파일 찾기" },
      { "<leader>fg", "<cmd>Telescope git_files<cr>",  desc = "Git 파일 찾기" },
      { "<leader>sg", "<cmd>Telescope live_grep<cr>",  desc = "Grep 검색" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>",    desc = "열린 버퍼 찾기" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>",  desc = "도움말 검색" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>",   desc = "최근 파일 찾기" },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- 성능 향상을 위한 FZF 네이티브 (설치 필수 권장)
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    opts = {
      defaults = {
        layout_strategy = "vertical",
        layout_config = { 
          height = 0.9, 
          width = 0.9,
          prompt_position = "top", -- 검색창을 상단으로
        },
        sorting_strategy = "ascending", -- 위에서 아래로 정렬
        mappings = {
          i = {
            ["<C-j>"] = "move_selection_next",
            ["<C-k>"] = "move_selection_previous",
            ["<C-n>"] = "cycle_history_next",
            ["<C-p>"] = "cycle_history_prev",
          },
        },
      },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      -- FZF 확장 로드
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
