-- Loaded before the plugins. LazyVim sets most options already:
-- https://www.lazyvim.org/configuration/general

-- Saving a file never changes how it is formatted. Space c f formats it.
vim.g.autoformat = false
vim.g.lazyvim_eslint_auto_format = false

-- No moving animations.
vim.g.snacks_animate = false

local opt = vim.opt
opt.scrolloff = 8 -- always keep 8 lines visible above and below the cursor
opt.breakindent = true -- a long line that wraps keeps its indent
opt.winborder = "rounded"

-- Nothing here needs these helpers, so nvim doesn't look for them.
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0
