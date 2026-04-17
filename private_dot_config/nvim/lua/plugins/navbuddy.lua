return {
  {
    "SmiteshP/nvim-navbuddy",
    dependencies = {
      "neovim/nvim-lspconfig", -- LSP client
      "SmiteshP/nvim-navic", -- breadcrumbs provider
      "MunifTanjim/nui.nvim", -- UI library
    },
    keys = {
      { "<leader>cn", "<cmd>Navbuddy<CR>", desc = "Code Navbuddy (code struct tree)" },
    },
    opts = {
      lsp = {
        auto_attach = true, -- 自动附加到支持 symbol 的 LSP
      },
      window = {
        border = "rounded",
        size = {
          width = "60%",
          height = "60%",
        },
        position = {
          row = "0%",
          col = "100%",
        },
        -- anchor = "NE", -- North-East(可能会造成壶盖)
      },
      icons = {
        File = "󰈙 ",
        Module = " ",
        Namespace = "󰌗 ",
        Package = "󰏖 ",
        Class = "󰌗 ",
        Method = "󰆧 ",
        Property = " ",
        Field = " ",
        Constructor = " ",
        Enum = "󰕘 ",
        Interface = "󰕘",
        Function = "󰊕 ",
        Variable = "󰆧 ",
        Constant = "󰏿 ",
        String = "󰀬 ",
        Number = "󰎠 ",
        Boolean = "◩ ",
        Array = "󰅪 ",
        Object = "󰅩 ",
        Key = "󰌋 ",
        Null = "󰟢 ",
        EnumMember = " ",
        Struct = "󰌗 ",
        Event = " ",
        Operator = "󰆕 ",
        TypeParameter = "󰊄 ",
      },
    },
  },
}
