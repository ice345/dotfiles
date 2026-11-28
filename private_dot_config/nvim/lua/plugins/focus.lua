return {
  "nvim-focus/focus.nvim",
  event = "VeryLazy",
  config = function()
    require("focus").setup({
      -- Keep the commands and manual toggle, but do not resize every time
      -- the cursor enters another split. This keeps sidebars and diagnostics
      -- visible while working across multiple windows.
      enable = true,
      autoresize = {
        enable = true,
        width = 140,
        height = 999,
      },
    })

    -- Focus is opt-in. The same key toggles the focused layout on and off.
    vim.cmd("FocusDisable")
    vim.keymap.set("n", "<leader>uF", "<cmd>FocusToggle<cr>", {
      desc = "Toggle focus layout",
      silent = true,
    })
  end,
}
