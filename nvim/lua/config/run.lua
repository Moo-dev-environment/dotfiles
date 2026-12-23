-- Space r r: save the file and run it in a window below.
-- Space r l: run the last one again, from any file.
local M = {}

local esc = vim.fn.shellescape

-- C and C++ programs are built here, so your project folders stay clean.
local out_dir = vim.fn.stdpath("cache") .. "/run"

---The command that builds a C or C++ file, and the program it makes.
---@param file string
---@param flags string
---@return string command, string program
function M.build(file, flags)
  vim.fn.mkdir(out_dir, "p")
  local program = out_dir .. "/" .. vim.fn.fnamemodify(file, ":t:r") .. "-" .. vim.fn.sha256(file):sub(1, 8)
  local compiler = vim.fn.fnamemodify(file, ":e") == "c" and "cc -std=c17" or "c++ -std=c++20"
  return ("%s -Wall -Wextra %s -o %s %s"):format(compiler, flags, esc(program), esc(file)), program
end

---The project's own Python if it has one.
---@param file string
local function python(file)
  for _, dir in ipairs(vim.fs.find(".venv", { path = file, upward = true, limit = 1 })) do
    if vim.fn.executable(dir .. "/bin/python") == 1 then
      return dir .. "/bin/python"
    end
  end
  return "python3"
end

local function compiled(file)
  local command, program = M.build(file, "-O2")
  return command .. " && " .. esc(program)
end

local function with(name)
  return function(file)
    return name .. " " .. esc(file)
  end
end

---@type table<string, fun(file: string): string>
local commands = {
  c = compiled,
  cpp = compiled,
  go = with("go run"),
  java = with("java"),
  javascript = with("node"),
  lua = with("nvim -l"),
  python = function(file)
    return esc(python(file)) .. " " .. esc(file)
  end,
  sh = with("bash"),
  typescript = with("node"),
  zsh = with("zsh"),
}

local last ---@type { command: string, file: string }?
local window ---@type snacks.win?

local function start()
  if window then
    window:close()
  end
  window = Snacks.terminal.open(last.command, {
    cwd = vim.fs.dirname(last.file),
    auto_close = false, -- keep the output until you press a key
    win = { position = "bottom", height = 0.35, wo = { winbar = " \u{f04b} " .. vim.fs.basename(last.file) } },
  })
end

function M.run()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" or vim.bo.buftype ~= "" then
    return Snacks.notify.warn("Save this as a file first.")
  end
  if vim.bo.modified then
    vim.cmd.write()
  end
  if vim.bo.filetype == "html" then
    return vim.ui.open(file)
  end
  local command = commands[vim.bo.filetype]
  if not command then
    return Snacks.notify.warn(("I don't know how to run a %s file."):format(vim.bo.filetype))
  end
  last = { command = command(file), file = file }
  start()
end

function M.again()
  if not last then
    return Snacks.notify.warn("Nothing was run yet. Space r r runs this file.")
  end
  vim.cmd("silent! wall")
  start()
end

return M
