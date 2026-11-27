local map = vim.keymap.set

-- ── General ───────────────────────────────────────────────────────────────────
map("n", ";", ":", { desc = "Enter command mode" })
map("n", "<Esc>", "<cmd>noh<CR>", { desc = "Clear highlights" })
map({ "n", "x" }, "<C-s>", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<C-c>", "<cmd>%y+<CR>", { desc = "Copy whole file" })
map("n", "<leader>n", "<cmd>set nu!<CR>", { desc = "Toggle line numbers" })
map("n", "<leader>rn", "<cmd>set rnu!<CR>", { desc = "Toggle relative numbers" })
map("n", "<leader>ds", vim.diagnostic.setloclist, { desc = "Diagnostics to loclist" })

map({ "n", "x" }, "<leader>/", "gc", { remap = true, desc = "Toggle comment" })
map({ "n", "x" }, "<leader>fm", function()
  require("conform").format { lsp_fallback = true }
end, { desc = "Format file" })

-- ── Insert mode ───────────────────────────────────────────────────────────────
map("i", "jk", "<Esc>", { desc = "Exit insert mode" })
map("i", "<C-b>", "<Esc>^i", { desc = "Move to start of line" })
map("i", "<C-e>", "<End>", { desc = "Move to end of line" })
map("i", "<C-h>", "<Left>", { desc = "Move left" })
map("i", "<C-l>", "<Right>", { desc = "Move right" })
map("i", "<C-j>", "<Down>", { desc = "Move down" })
map("i", "<C-k>", "<Up>", { desc = "Move up" })

-- ── Window navigation ─────────────────────────────────────────────────────────
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })

-- ── Buffers ───────────────────────────────────────────────────────────────────
local function cycle_buffer(dir)
  if not pcall(vim.cmd, dir == 1 and "bnext" or "bprevious") then
    vim.cmd(dir == 1 and "bfirst" or "blast")
  end
end

map("n", "<Tab>", function()
  cycle_buffer(1)
end, { desc = "Next buffer" })
map("n", "<S-Tab>", function()
  cycle_buffer(-1)
end, { desc = "Previous buffer" })
map("n", "<leader>b", "<cmd>enew<CR>", { desc = "New buffer" })
map("n", "<leader>x", "<cmd>bdelete<CR>", { desc = "Close buffer" })

-- ── Files / pickers (telescope) ───────────────────────────────────────────────
map("n", "<C-n>", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>e", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map(
  "n",
  "<leader>fa",
  "<cmd>Telescope find_files follow=true no_ignore=true hidden=true<CR>",
  { desc = "Find all files" }
)
map("n", "<leader>fw", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
map("n", "<leader>fz", "<cmd>Telescope current_buffer_fuzzy_find<CR>", { desc = "Fuzzy find in buffer" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find buffers" })
map("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help tags" })
map("n", "<leader>ma", "<cmd>Telescope marks<CR>", { desc = "Find marks" })
map("n", "<leader>cm", "<cmd>Telescope git_commits<CR>", { desc = "Git commits" })
map("n", "<leader>gt", "<cmd>Telescope git_status<CR>", { desc = "Git status" })
map("n", "<leader>pt", "<cmd>Telescope builtin<CR>", { desc = "All pickers" })
map("n", "<leader>th", "<cmd>Telescope colorscheme<CR>", { desc = "Themes" })
map("n", "<leader>ch", "<cmd>Telescope keymaps<CR>", { desc = "Cheatsheet" })

-- ── Terminals ─────────────────────────────────────────────────────────────────
local term = require "config.term"

map("t", "<C-x>", "<C-\\><C-N>", { desc = "Leave terminal mode" })
map("n", "<leader>h", function()
  term.new "sp"
end, { desc = "Terminal horizontal" })
map("n", "<leader>v", function()
  term.new "vsp"
end, { desc = "Terminal vertical" })
map({ "n", "t" }, "<A-h>", function()
  term.toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "Toggle horizontal term" })
map({ "n", "t" }, "<A-v>", function()
  term.toggle { pos = "vsp", id = "vtoggleTerm" }
end, { desc = "Toggle vertical term" })
map({ "n", "t" }, "<A-i>", function()
  term.toggle { pos = "float", id = "floatTerm" }
end, { desc = "Toggle floating term" })

-- ── Which-key ─────────────────────────────────────────────────────────────────
map("n", "<leader>wK", "<cmd>WhichKey<CR>", { desc = "All keymaps" })
map("n", "<leader>wk", function()
  vim.cmd("WhichKey " .. vim.fn.input "WhichKey: ")
end, { desc = "Query keymap" })

-- ── Swedish keyboard layout ───────────────────────────────────────────────────
map("i", "å", "<Esc>", { desc = "Exit insert mode" })
map("v", "å", "<Esc>", { desc = "Exit visual mode" })
map({ "n", "v" }, "ö", "}", { desc = "Next paragraph" })
map({ "n", "v" }, "ä", "{", { desc = "Previous paragraph" })
map({ "n", "v" }, "Ö", "^", { desc = "First non-blank character" })
map({ "n", "v" }, "Ä", "$", { desc = "End of line" })
map("n", "Å", "ggVG", { desc = "Select entire file" })
map("i", "Å", "<Esc>ggVG", { desc = "Select entire file" })
map("v", "Å", "<Esc>ggVG", { desc = "Select entire file" })
