-- ~/.config/nvim/lua/plugins/clangd_extensions.lua
return {
  {
    "p00f/clangd_extensions.nvim",
    ft = { "c", "cpp"},
    config = function()
      require("clangd_extensions").setup({
        server = {
          -- clangd는 이미 vim.lsp.start로 직접 띄우므로
          -- 여기서는 attach/override 하지 않음
          override = false,
        },
        extensions = {
          autoSetHints = true,
          inlay_hints = {
            inline = true,
            only_current_line = false,
            show_parameter_hints = true,
            parameter_hints_prefix = "<- ",
            other_hints_prefix = "=> ",
          },
          ast = {
            role_icons = {
              type = "T",
              declaration = "D",
              expression = "E",
              statement = "S",
              specifier = "S",
              template_argument = "T",
            },
            kind_icons = {},
          },
        },
      })
    end,
  },
}

