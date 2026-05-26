------------------------------------------------------------
-- 🌟 Neovim 配置入口 (Neovim 0.12+)
------------------------------------------------------------

require("user.options")
require("user.keymaps")

-- 引导 lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("user.plugins", {
  install = { colorscheme = { "tokyonight" } },
  checker = { enabled = false },
  change_detection = { notify = false },
})

vim.cmd.colorscheme("tokyonight")

print("✅ Neovim 配置加载成功！")
