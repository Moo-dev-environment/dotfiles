-- Things that happen by themselves. LazyVim's own:
-- https://www.lazyvim.org/configuration/general#auto-commands
local group = vim.api.nvim_create_augroup("my_autocmds", { clear = true })

-- New files in these languages get 4 spaces. In a file that already has code,
-- guess-indent.nvim finds out what it uses.
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "c", "cpp", "java", "kotlin", "python" },
  callback = function()
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
  end,
})

-- Show it right away when Claude, git or another program changes an open file,
-- also while you are in another window. Files you are editing are never replaced.
local timer = assert(vim.uv.new_timer())
timer:start(
  2000,
  2000,
  vim.schedule_wrap(function()
    if vim.fn.mode() == "n" and vim.fn.getcmdwintype() == "" then
      vim.cmd("silent! checktime")
    end
  end)
)
