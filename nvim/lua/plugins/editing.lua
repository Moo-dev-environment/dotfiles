-- Small helpers while you type and look around.
return {
  -- Uses the tabs or spaces that a file already has.
  { "nmac427/guess-indent.nvim", event = { "BufReadPost", "BufNewFile" }, opts = {} },

  -- See everything that changed since the last commit, side by side. Good for
  -- checking what Claude did.
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "View All Changes" },
      { "<leader>gV", "<cmd>DiffviewFileHistory %<cr>", desc = "View History of This File" },
    },
    opts = {
      enhanced_diff_hl = true,
      keymaps = {
        view = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close" } } },
        file_panel = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close" } } },
        file_history_panel = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close" } } },
      },
    },
  },

  -- Space a c: Claude beside your file, always inside nvim. (By itself the plugin
  -- would control Ghostty when nvim runs outside tmux.) To connect a Claude that
  -- already runs in another window, type /ide there.
  {
    "coder/claudecode.nvim",
    opts = { terminal = { provider = "snacks", split_width_percentage = 0.4 } },
  },

  -- The name of the "run" keys in the Space menu.
  {
    "folke/which-key.nvim",
    opts = { spec = { { "<leader>r", group = "run", icon = { icon = "\u{f04b} ", color = "green" } } } },
  },
}
