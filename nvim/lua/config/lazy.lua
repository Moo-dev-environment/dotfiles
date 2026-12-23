-- Downloads the plugin manager the first time, then loads LazyVim and lua/plugins.
local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(path) then
  local output = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    path,
  })
  if vim.v.shell_error ~= 0 then
    error("Could not install lazy.nvim:\n" .. output)
  end
end

vim.opt.runtimepath:prepend(path)
require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    { import = "plugins" },
  },
  install = { colorscheme = { "catppuccin-mocha", "habamax" } },
  checker = { enabled = false }, -- update when you want to: Space l, then U
  change_detection = { notify = false },
  rocks = { enabled = false },
  performance = {
    -- old built-in plugins that nothing here uses
    rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" } },
  },
})
