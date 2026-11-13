return {
  "iamcco/markdown-preview.nvim",
  init = function()
    vim.g.mkdp_port = "8888"
    vim.g.mkdp_open_to_the_world = 1
    -- 👇 加上这一行！让 Neovim 把真正的访问路径打印出来
    vim.g.mkdp_echo_preview_url = 1 
  end,
}
