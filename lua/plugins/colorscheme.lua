return {
  -- 1. 安装主题插件
  { "catppuccin/nvim", name = "catppuccin", lazy = false, priority = 1000 },
  { "folke/tokyonight.nvim", lazy = false, priority = 1000 },
  { "ellisonleao/gruvbox.nvim", lazy = false, priority = 1000 },
  { "rebelot/kanagawa.nvim", lazy = false, priority = 1000 },
  { "rose-pine/neovim", name = "rose-pine", lazy = false, priority = 1000 },
  
  -- 加入 One Dark
  { 
    "navarasu/onedark.nvim", 
    lazy = false, 
    priority = 1000,
    opts = {
      style = "dark", -- 可选: dark, darker, cool, deep, warm, warmer, light
    },
  },

  -- 2. 切换主题
  {
    "LazyVim/LazyVim",
    opts = {
      -- 想用 One Dark 时，把下面这行改成 "onedark"
      colorscheme = "onedark", 
    },
  },
}
