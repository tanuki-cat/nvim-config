# Neovim Config

我的 Neovim 个人配置，适配 Neovim 0.12+。

## 功能

- 🌲 文件树 (nvim-tree)
- 📑 顶部 buffer tab (bufferline)
- 📊 底部状态栏 (lualine)
- 🔍 模糊搜索 (telescope)
- 🎨 语法高亮 (treesitter, main 分支)
- 🧠 LSP + 自动补全 (mason + nvim-cmp)
- 🎯 Git 状态提示 (gitsigns)
- 🌃 主题 (tokyonight)

## 依赖

- Neovim 0.12+
- Git
- `tree-sitter` CLI: `brew install tree-sitter`
- Nerd Font（用于图标显示）
- 一个 C 编译器（macOS: Xcode Command Line Tools）

## 安装

\`\`\`bash
git clone https://github.com/你的用户名/nvim-config.git ~/.config/nvim
nvim
\`\`\`

首次启动 lazy.nvim 会自动下载插件，Mason 会自动安装 LSP servers。

## 主要快捷键

Leader 键: `<Space>`

| 快捷键 | 功能 |
|---|---|
| `<leader>e` | 切换文件树 |
| `<leader>ff` | 搜索文件 |
| `<leader>fg` | 全局搜索文本 |
| `<leader>fb` | 切换 buffer |
| `<S-h>` / `<S-l>` | 上/下一个 buffer |
| `gd` | 跳转到定义 |
| `K` | 显示文档 |
| `<leader>rn` | 重命名 |
| `<leader>fm` | 格式化 |
