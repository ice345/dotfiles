return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ["*"] = {
        keys = {
          { "K", false },
          { "<C-k>", false, mode = "i" },
        },
      },
      marksman = false,
      typst_lsp = {
        cmd = { "typst-lsp" },
        filetypes = { "typst" },
      },
      clangd = {
        cmd = {
          "clangd",
          "--background-index", -- 后台索引，提升跨文件跳转速度
          "--clang-tidy", -- 启用 clang-tidy 检查
          "--completion-style=detailed", -- 提供更详细的补全提示
          "--header-insertion=iwyu", -- 自动 include 缺失的头文件
          "--header-insertion-decorators=0", -- 去掉插入时的注释标记
        },
        on_attach = function(client, _)
          local cwd = vim.fn.getcwd()
          if cwd:find("xv6%-riscv%-src") then
            -- 在 xv6 项目里禁止自动格式化
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
            client.server_capabilities.documentOnTypeFormattingProvider = false
            vim.b.autoformat = false
          end
        end,
      },
    },
  },
}
