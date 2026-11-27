local opt = vim.opt
local o = vim.o

-- ui
o.laststatus = 3
o.showmode = false
o.splitkeep = "screen"
o.termguicolors = true
o.cursorline = true
o.cursorlineopt = "number"
o.number = true
o.relativenumber = true
o.numberwidth = 2
o.ruler = false
o.signcolumn = "yes"
opt.fillchars = { eob = " " }
opt.shortmess:append "sI"

-- editing
o.clipboard = "unnamedplus"
o.mouse = "a"
o.ignorecase = true
o.smartcase = true
o.undofile = true
o.updatetime = 250
o.timeoutlen = 400

-- indenting
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.smartindent = true

-- windows
o.splitbelow = true
o.splitright = true
opt.whichwrap:append "<>[]hl"

-- disable unused providers
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
