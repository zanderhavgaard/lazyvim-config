return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "cue" } },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        cue = { mason = false }, -- runs `cue lsp` from the system binary
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { cue = { "cue_fmt" } },
    },
  },
}
