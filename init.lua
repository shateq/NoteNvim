--[[ NOTERNVIM
Features needed for Markdown notetaking
Supporting common operations for writers
]] --

vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt

o.clipboard = "unnamed,unnamedplus"
o.relativenumber = true
o.wrap = true
o.cursorline = true
o.showmode = true

o.inccommand = "split"
o.ignorecase = true
o.smartcase = true

o.timeoutlen = 400
o.synmaxcol = 300

o.backup = false
o.swapfile = false

vim.keymap.set("c", ":", function()
  require("snacks").input({
    prompt = ":",                  -- Optional: customize prompt
    default = vim.fn.getcmdline(), -- Pre-fill with current command
  }, function(value)
    if value then
      vim.cmd(value)
    end
  end)
end, { desc = "Use snacks.nvim input for : commands" })

local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system {
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  }
end
-- Add lazy to the `runtimepath`, this allows us to `require` it.
---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup {
  rocks = {
    hererocks = true,
  },
  spec = "notenvim.plugins",
  checker = { enabled = false },
  change_detection = { notify = false },
}
