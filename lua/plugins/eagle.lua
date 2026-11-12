return {
  "soulis-1256/eagle.nvim",
  config = function()
    require("eagle").setup({
      keyboard_mode = true, -- 开启纯键盘模式
    })
    -- 将 Tab 键映射为打开 eagle 悬停窗
    vim.keymap.set("n", "<Tab>", ":EagleWin<CR>", { noremap = true, silent = true, desc = "Eagle 悬停信息" })
  end,
}
