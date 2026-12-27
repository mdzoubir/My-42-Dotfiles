return {
  -- let kitty's transparency show through
  { "catppuccin/nvim", name = "catppuccin", opts = { transparent_background = true } },

  -- borders on hover docs
  { "folke/noice.nvim", opts = { presets = { lsp_doc_border = true } } },

  -- rounded statusline
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
        component_separators = "",
      },
    },
  },

  -- custom start screen title
  {
    "folke/snacks.nvim",
    opts = { dashboard = { preset = { header = "M Z O U B I R" } } },
  },
}
