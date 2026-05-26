------------------------------------------------------------
-- 全局快捷键
------------------------------------------------------------
local map = vim.keymap.set

map("n", "<leader>w", "<cmd>w<CR>", { desc = "保存" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "退出" })
map("n", "<leader>Q", "<cmd>qa!<CR>", { desc = "强制全部退出" })

map("n", "<C-h>", "<C-w>h", { desc = "左窗口" })
map("n", "<C-j>", "<C-w>j", { desc = "下窗口" })
map("n", "<C-k>", "<C-w>k", { desc = "上窗口" })
map("n", "<C-l>", "<C-w>l", { desc = "右窗口" })

map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "上一个 buffer" })
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "下一个 buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "关闭 buffer" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "下移行" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "上移行" })

map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

map("n", "<Esc>", "<cmd>nohlsearch<CR>")
