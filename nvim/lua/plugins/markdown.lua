return {
  -- No markdownlint: its style warnings (80-character lines etc.) covered the text.
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.markdown = nil
    end,
  },
  -- Space c p: open or close a live rendered preview beside the file.
  {
    "MeanderingProgrammer/render-markdown.nvim",
    keys = {
      { "<leader>cp", "<cmd>RenderMarkdown preview<cr>", ft = "markdown", desc = "Markdown Preview" },
    },
  },
}
