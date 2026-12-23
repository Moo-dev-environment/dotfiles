-- My own keys. LazyVim's keys: press Space and wait, or Space s k to search them.
local map = vim.keymap.set

-- stylua: ignore start
map("n", "<leader>rr", function() require("config.run").run() end, { desc = "Run This File" })
map("n", "<leader>rl", function() require("config.run").again() end, { desc = "Run the Last One Again" })
-- stylua: ignore end

-- Keep the text selected while moving it left or right, and keep what you
-- copied when you paste over a selection.
map("x", "<", "<gv")
map("x", ">", ">gv")
