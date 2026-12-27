return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "basic",
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
              },
            },
          },
        },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = { python = { "flake8", "mypy" } },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "flake8", "mypy" } },
  },
}
