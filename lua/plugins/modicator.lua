return {
  "mawkler/modicator.nvim",
  dependencies = { "nvim-lualine/lualine.nvim" },

  init = function()
    vim.opt.termguicolors = true
    vim.opt.number        = true
    vim.opt.cursorline    = true
    vim.opt.signcolumn    = "yes"
  end,

  config = function()
    require("modicator").setup({
      highlights    = { defaults = { bold = true } },
      show_warnings = false,
    })

    vim.api.nvim_set_hl(0, "CursorLine",   { bg = "none" })
    vim.api.nvim_set_hl(0, "CursorLineNr", { bg = "none" })

    local function clear_bg()
      vim.api.nvim_set_hl(0, "CursorLine",   { bg = "none" })
      vim.api.nvim_set_hl(0, "CursorLineNr", { bg = "none" })
    end

    vim.api.nvim_create_autocmd({ "ModeChanged", "ColorScheme" }, {
      callback = clear_bg,
    })
  end,
}

