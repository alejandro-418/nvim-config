return {
  "rebelot/kanagawa.nvim",
  name     = "kanagawa",
  priority = 1000,
  config = function()
    require("kanagawa").setup({
      theme = "dragon",
      background = {
        dark = "dragon",
        light = "lotus",
      },
    })
    vim.cmd.colorscheme("kanagawa-dragon")
  end,
}
