return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {},
        cssls = {},
        html = {},
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "css", "scss" } },
  },
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonLog", "MasonUninstall", "MasonUninstallAll" },
    opts = { ensure_installed = { "debugpy", "shellcheck" } },
  },
  {
    "mfussenegger/nvim-dap",
    opts = function()
      if vim.fn.executable("tsx") == 1 or vim.fn.executable("ts-node") == 1 then
        return
      end
      -- Current Node can run ordinary .ts scripts directly.
      for _, config in ipairs(require("dap").configurations.typescript or {}) do
        if config.request == "launch" and config.runtimeExecutable == "ts-node" then
          config.runtimeExecutable = "node"
        end
      end
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_format" },
        sh = { "shfmt" },
      },
    },
  },
  -- Markdown previews render in the editor with render-markdown.nvim.
  { "iamcco/markdown-preview.nvim", enabled = false },
}
