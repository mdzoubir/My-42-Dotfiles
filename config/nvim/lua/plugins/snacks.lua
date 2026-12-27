return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            -- hidden = true, -- show dotfiles (like .gitignore, .env)
            ignored = true, -- show gitignored folders (like data/)
          },
        },
      },
    },
  },
}
