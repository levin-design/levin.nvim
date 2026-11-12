return {
  {
    "LazyVim/LazyVim",
    init = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local bufnr = args.buf
          
          -- 封装一个函数来安全地添加菜单项
          local function add_menu(name, fn)
            -- 1. 创建用户命令
            vim.api.nvim_buf_create_user_command(bufnr, name, fn, {})
            
            -- 2. 安全移除旧菜单（加 silent! 防止报错）
            vim.cmd("silent! aunmenu PopUp." .. name)
            
            -- 3. 添加新菜单，注意用 \ 转义空格
            vim.cmd("amenu PopUp." .. name .. " <cmd>" .. name .. "<CR>")
          end

          -- 依次添加 LSP 功能到右键菜单
          add_menu("LspDefinition", vim.lsp.buf.definition)
          add_menu("LspImplementation", vim.lsp.buf.implementation)
          add_menu("LspReferences", vim.lsp.buf.references)
          add_menu("LspRename", vim.lsp.buf.rename)
          add_menu("LspHover", vim.lsp.buf.hover)
        end,
      })
    end,
  },
}
