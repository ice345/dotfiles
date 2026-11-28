return {
  {
    "stevearc/oil.nvim",
    keys = {
      {
        "-",
        function()
          require("oil").open()
        end,
        desc = "Oil current file directory",
      },
      {
        "<leader>fo",
        function()
          require("oil").open()
        end,
        desc = "Oil current file directory",
      },
      {
        "<leader>fO",
        function()
          require("oil").open(LazyVim.root())
        end,
        desc = "Oil root directory",
      },
    },
    opts = {
      default_file_explorer = false,
      skip_confirm_for_simple_edits = true,
      delete_to_trash = true,
      columns = { "icon" },
      keymaps = {
        ["q"] = "actions.close",
      },
      view_options = {
        show_hidden = true,
      },
    },
  },
}
