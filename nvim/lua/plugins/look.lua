-- Colours and the start screen.
return {
  -- Catppuccin Mocha, the same as in Ghostty, tmux and the shell. The background
  -- stays see-through, so Ghostty's shows.
  { "LazyVim/LazyVim", opts = { colorscheme = "catppuccin-mocha", news = { lazyvim = false } } },
  { "catppuccin/nvim", name = "catppuccin", opts = { transparent_background = true } },

  -- Every pair of brackets gets its own colour.
  { "HiPhish/rainbow-delimiters.nvim", event = "LazyFile", main = "rainbow-delimiters.setup", opts = {} },

  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
        },
        sections = {
          { section = "header" },
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup" },
          { pane = 2, icon = "\u{f0c5} ", title = "Recent files", section = "recent_files", indent = 2, padding = 1 },
          { pane = 2, icon = "\u{f07c} ", title = "Projects", section = "projects", indent = 2, padding = 1 },
        },
      },
      -- Open a picture and you see it. In Markdown it shows when the cursor is on it.
      image = { enabled = true, doc = { inline = false } },
    },
  },
}
