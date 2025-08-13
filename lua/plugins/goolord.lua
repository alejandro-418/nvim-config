return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VimEnter",
  config = function()
    local alpha     = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.val = {
  "                      __               ",
  "                     |  \\              ",
  " _______   __     __  \\$$ ______ ____  ",
  "|       \\ |  \\   /  \\|  \\|      \\    \\ ",
  "| $$$$$$$\\ \\$$\\ /  $$| $$| $$$$$$\\$$$$\\",
  "| $$  | $$  \\$$\\  $$ | $$| $$ | $$ | $$",
  "| $$  | $$   \\$$ $$  | $$| $$ | $$ | $$",
  "| $$  | $$    \\$$$   | $$| $$ | $$ | $$",
  " \\$$   \\$$     \\$     \\$$ \\$$  \\$$  \\$$",
  "                                       ",
  "                                       ",
}


    dashboard.section.buttons.val = {
      dashboard.button("e"  , "  New file"        , ":ene | startinsert<CR>"),
      dashboard.button("f f", "  Find file"       , ":Telescope find_files<CR>"),
      dashboard.button("f h", "  Recent files"    , ":Telescope oldfiles<CR>"),
      dashboard.button("f g", "  Live grep"       , ":Telescope live_grep<CR>"),
      dashboard.button("f m", "  Marks/Bookmarks" , ":Telescope marks<CR>"),
      dashboard.button("s l", "  Last session"    , ":SessionManager load_last_session<CR>"),
      dashboard.button("q"  , "󰅚  Quit"           , ":qa<CR>"),
    }
    dashboard.section.buttons.opts.hl_shortcut = "Keyword"

    dashboard.opts.opts.noautocmd = true
    alpha.setup(dashboard.opts)
  end,
}

