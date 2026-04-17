return {
  "mbbill/undotree",
  keys = {
    {
      "<leader>cu",
      function()
        vim.cmd("UndotreeToggle")
      end,
      desc = "Toggle Undotree",
    },
  },
}
