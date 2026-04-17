return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "InsertEnter",
  config = function()
    require("copilot").setup({
      filetypes = {
        markdown = true,
      },
      suggestion = {
        enabled = true,
        auto_trigger = true,
        keymap = {
          accept = "<C-l>",
          -- accept = "<Tab>",
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      panel = { enabled = false },
    })

    -- 添加 Copilot 控制命令
    vim.api.nvim_create_user_command("CopilotEnable", function()
      vim.cmd("Copilot enable")
    end, {})

    vim.api.nvim_create_user_command("CopilotDisable", function()
      vim.cmd("Copilot disable")
    end, {})

    vim.api.nvim_create_user_command("CopilotStatus", function()
      vim.cmd("Copilot status")
    end, {})
  end,
}
