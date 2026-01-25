-- ~/.config/nvim/lua/plugins/clangd_extensions.lua
return {
  {
    "p00f/clangd_extensions.nvim",
    ft = { "c", "cpp" },
    -- config 대신 opts를 사용해 선언적으로 설정합니다.
    opts = {
      inlay_hints = {
        inline = true,
        only_current_line = false,
        show_parameter_hints = true,
        parameter_hints_prefix = "<- ",
        other_hints_prefix = "=> ",
      },
      ast = {
        role_icons = {
          type = "",
          declaration = "",
          expression = "",
          statement = "",
          specifier = "",
          template_argument = "",
        },
      },
    },
    config = function(_, opts)
      require("clangd_extensions").setup(opts)
    end,
  },
}
