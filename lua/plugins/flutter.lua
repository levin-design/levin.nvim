-- Flutter / Dart 开发支持
-- SDK 位于 ~/flutter(安装步骤见 README 的「Flutter 开发环境」一节)
return {
  {
    "nvim-flutter/flutter-tools.nvim",
    ft = "dart",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "mfussenegger/nvim-dap",
    },
    keys = {
      { "<leader>Fr", "<cmd>FlutterRun<cr>", desc = "Flutter Run" },
      { "<leader>FR", "<cmd>FlutterReload<cr>", desc = "Flutter Hot Reload" },
      { "<leader>Fh", "<cmd>FlutterRestart<cr>", desc = "Flutter Hot Restart" },
      { "<leader>Fq", "<cmd>FlutterQuit<cr>", desc = "Flutter Quit" },
      { "<leader>Fd", "<cmd>FlutterDevices<cr>", desc = "Flutter Devices" },
      { "<leader>Fe", "<cmd>FlutterEmulators<cr>", desc = "Flutter Emulators" },
      { "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", desc = "Flutter Outline" },
      { "<leader>Fl", "<cmd>FlutterLspRestart<cr>", desc = "Flutter LSP Restart" },
    },
    config = function()
      require("flutter-tools").setup({
        -- 显式指定 SDK 路径,即使 PATH 未生效也能工作
        flutter_path = vim.fn.expand("~/flutter/bin/flutter"),
        ui = { border = "rounded" },
        decorations = {
          statusline = { app_device = true, device = true, project_name = true },
        },
        debugger = {
          enabled = true,
          run_via_dap = true,
          exception_breakpoints = {},
        },
        widget_guides = { enabled = true },
        closing_tags = { enabled = true },
        lsp = {
          -- Neovim 0.12 起颜色高亮改由 vim.lsp.document_color 管理,
          -- 不再传入 lsp.color,否则会触发弃用警告
          -- 复用 blink.cmp 的补全能力
          capabilities = require("blink.cmp").get_lsp_capabilities(),
        },
      })

      -- Flutter 组件树里的颜色值高亮(Neovim 0.12 的新 API)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("flutter_document_color", { clear = true }),
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if client and client.name == "dartls" and vim.lsp.document_color then
            vim.lsp.document_color.enable(true, { bufnr = ev.buf })
          end
        end,
      })
    end,
  },
  -- LSP 统一交给 flutter-tools,避免和 dartls 重复 attach 同一个 buffer
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dartls = { enabled = false },
      },
    },
  },
  -- <leader>F 快捷键组
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = { { "<leader>F", group = "Flutter" } },
    },
  },
}
