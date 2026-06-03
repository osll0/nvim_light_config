return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      heading = {
        enabled = true,
      },

      checkbox = {
        enabled = true,
      },

      code = {
        enabled = true,
        sign = false,
      },
    },
    keys = {
      {
        "<leader>mr",
        "<cmd>RenderMarkdown toggle<CR>",
        desc = "Markdown 렌더 토글",
      },
    },
  }
}
