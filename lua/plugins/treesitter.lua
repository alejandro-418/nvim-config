return {
  "nvim-treesitter/nvim-treesitter",
  build  = ":TSUpdate",
  event  = { "BufReadPost", "BufNewFile" },
  opts   = {
    ensure_installed = { "lua", "c", "python" },
    highlight        = { enable = true },
    indent           = { enable = true },
  },
}

