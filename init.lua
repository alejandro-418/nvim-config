vim.g.mapleader = " "
vim.opt.expandtab   = true
vim.opt.tabstop     = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth  = 2

require("config.lazy")
local function clear_number_bg()

  vim.api.nvim_set_hl(0, "SignColumn",         { bg = "none" })
  vim.api.nvim_set_hl(0, "DiagnosticSignWarn", { bg = "none" })

  for _, grp in ipairs({ "LineNr", "CursorLineNr" }) do
    local h = vim.api.nvim_get_hl(0, { name = grp, link = false }) or {}
    vim.api.nvim_set_hl(0, grp, {
      fg     = h.fg or h.foreground,
      bold   = h.bold,
      italic = h.italic,
      bg     = "none",
    })
  end
end

vim.schedule(clear_number_bg)

local augrp = vim.api.nvim_create_augroup("NoNumberBG", { clear = true })
vim.api.nvim_create_autocmd({ "ColorScheme", "ModeChanged" }, {
  group = augrp,
  callback = clear_number_bg,
})

