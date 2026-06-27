-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- ~/.config/nvim/lua/config/keymaps.lua
-- Elite Workstation Keymaps (Modern Neovim API)
-- Zero-Conflict Optimization for LazyVim (Neovim-only scope)

local map = vim.keymap.set

-- ----------------------------------------------------------------------------
-- CRITICAL BUG FIXES & SAFETY GUARDS
-- ----------------------------------------------------------------------------
-- Safe deletion helper: prevents startup crashes if maps are already unlinked
local function safe_del(mode, key)
  pcall(vim.keymap.del, mode, key)
end

safe_del("n", "<C-Up>")
safe_del("n", "<C-Down>")
safe_del("n", "<C-Left>")
safe_del("n", "<C-Right>")

-- ----------------------------------------------------------------------------
-- 1. BUTTER-SMOOTH MOTION & SCREEN CENTERING (Eye Strain Reduction)
-- ----------------------------------------------------------------------------
-- Vertical scrolling that keeps your view locked perfectly centered
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll Down + Center", silent = true })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll Up + Center", silent = true })

-- Search jumping that automatically forces viewport centering and unfolds text
map("n", "n", "nzzzv", { desc = "Next Match (Centered)", silent = true })
map("n", "N", "Nzzzv", { desc = "Prev Match (Centered)", silent = true })

-- Page Up/Down keyboard compatibility mapping
map("n", "<PageDown>", "<C-d>zz", { silent = true })
map("n", "<PageUp>", "<C-u>zz", { silent = true })

-- Smooth line-join: keeps your cursor at its original position instead of jumping
map("n", "J", "mzJ`z", { desc = "Smooth Line Join" })

-- ----------------------------------------------------------------------------
-- 2. PREMIUM TEXT MANIPULATION & REGISTER MANAGEMENT (Anti-Clobber)
-- ----------------------------------------------------------------------------
-- Visual block line-shifting (uses atomic commands to preserve visual selection)
map("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move Block Down", silent = true })
map("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move Block Up", silent = true })

-- Premium Paste: dumps target to void register first so your clipboard isn't overwritten
map("x", "p", [["_dP]], { desc = "De-clobber Paste", silent = true })

-- Black Hole operations: delete text without wiping out what you recently copied
map({ "n", "x" }, "<leader>d", [["_d]], { desc = "Delete to Void Register" })

-- Continuous indentation: prevents Neovim from dropping your selection highlight
map("x", "<", "<gv", { desc = "Indent Left & Keep Selection", silent = true })
map("x", ">", ">gv", { desc = "Indent Right & Keep Selection", silent = true })

-- God-Tier Macro: instantly select the last block of text you pasted or changed
map("n", "gV", "`[v`]", { desc = "Select Last Changed/Pasted Text", silent = true })

-- ----------------------------------------------------------------------------
-- 3. WINDOW ARRANGEMENT (Neovim splits only)
-- ----------------------------------------------------------------------------
-- Dedicated clean layouts under the Window namespace:
map("n", "<leader>ws", "<C-W>s", { desc = "Split Window Horizontally", silent = true })
map("n", "<leader>wv", "<C-W>v", { desc = "Split Window Vertically", silent = true })

-- Leader fallbacks for focus movement between Neovim splits
map("n", "<leader>wh", "<C-w>h", { desc = "Focus Left Window", silent = true })
map("n", "<leader>wj", "<C-w>j", { desc = "Focus Lower Window", silent = true })
map("n", "<leader>wk", "<C-w>k", { desc = "Focus Upper Window", silent = true })
map("n", "<leader>wl", "<C-w>l", { desc = "Focus Right Window", silent = true })

-- Capital Home Row Window Resizing (Eliminates confusing arrow-key reaches)
map("n", "<leader>wH", "<cmd>vertical resize -5<CR>", { desc = "Decrease Width (-5)", silent = true })
map("n", "<leader>wL", "<cmd>vertical resize +5<CR>", { desc = "Increase Width (+5)", silent = true })
map("n", "<leader>wK", "<cmd>resize +5<CR>", { desc = "Increase Height (+5)", silent = true })
map("n", "<leader>wJ", "<cmd>resize -5<CR>", { desc = "Decrease Height (-5)", silent = true })

-- ----------------------------------------------------------------------------
-- 4. BUFFER NAVIGATION & SANER WORKFLOWS
-- ----------------------------------------------------------------------------
-- Instant tab/buffer flipping using Home Row Shift modifiers
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer", silent = true })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer", silent = true })

-- Premium Save: Accessible everywhere with complete context exit protection
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Atomic File Save", silent = true })

-- Smart global search and replace for the exact word your cursor is sitting on
map("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Refactor Word Under Cursor" })

-- ----------------------------------------------------------------------------
-- 5. QUALITY OF LIFE & DIAGNOSTIC AUTOMATION
-- ----------------------------------------------------------------------------
-- NOTE: the previous version remapped Q -> q (record macro) and disabled q
-- globally with <Nop>. That breaks LazyVim/Neovim defaults that rely on
-- plain `q` in special buffers: closing floating windows (e.g. LSP hover,
-- which-key), quitting quickfix/location-list windows, and exiting command-line
-- window (q: / q? / q/). A global <Nop> on "n" mode q kills all of that even
-- though it looks scoped to normal mode, because those buffers are still
-- normal-mode buffers. Fix: keep `q` as macro-record everywhere EXCEPT in the
-- few file types where you actually want a single-key close, and don't
-- touch `q` globally at all.

-- Optional: single-key close for read-only/help-like buffers, instead of
-- disabling `q` everywhere. Uncomment if you want this and list the
-- filetypes you actually use it in.
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = { "help", "qf", "lspinfo", "checkhealth" },
--   callback = function(args)
--     vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = args.buf, silent = true, desc = "Close Buffer" })
--   end,
-- })

-- Standardized instant terminal drop-out
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Escape Terminal Mode", silent = true })

-- Quickfix list navigation that forces centered layout views immediately
map("n", "[q", function()
  local success = pcall(vim.cmd.cprev)
  if success then vim.cmd("normal! zz") end
end, { desc = "Previous Quickfix (Centered)", silent = true })

map("n", "]q", function()
  local success = pcall(vim.cmd.cnext)
  if success then vim.cmd("normal! zz") end
end, { desc = "Next Quickfix (Centered)", silent = true })

