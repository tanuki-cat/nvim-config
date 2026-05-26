------------------------------------------------------------
-- Telescope 模糊搜索
------------------------------------------------------------
require("telescope").setup({
  defaults = {
    layout_strategy = "horizontal",
    layout_config = { prompt_position = "top" },
    sorting_strategy = "ascending",
    path_display = { "truncate" },
  },
})

local map = vim.keymap.set
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "文件搜索" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "全局搜索" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Buffer 列表" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "帮助搜索" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", { desc = "最近文件" })
