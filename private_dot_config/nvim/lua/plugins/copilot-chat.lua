-- The all config is in /home/ice/.local/share/nvim/lazy/CopilotChat.nvim/lua/CopilotChat/config.lua
return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    opts = {
      window = {
        layout = "float",
        border = "rounded",
        width = 0.7,
        height = 0.7,
      },
    },
    -- model = "claude-3.7-sonnet-20240229",
    config = function(_, opts)
      require("CopilotChat").setup(opts)

      -- 自动设置 CopilotChat 的浮动窗口为 modifiable
      vim.api.nvim_create_autocmd("BufWinEnter", {
        pattern = "copilot-chat-*", -- 根据 CopilotChat 实际 buffer 名可能需要调整
        callback = function(args)
          vim.bo[args.buf].modifiable = true
        end,
      })
    end,
  },
}
