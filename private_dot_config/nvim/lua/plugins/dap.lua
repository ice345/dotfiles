return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "jay-babu/mason-nvim-dap.nvim",
    },
    config = function()
      local dap = require("dap")

      -- Rust adapter 配置 (CodeLLDB)
      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb",
          args = { "--port", "${port}" },
        },
      }

      dap.configurations.rust = {
        {
          name = "Launch Rust program",
          type = "codelldb",
          request = "launch",
          program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          args = {},
        },
      }

      -- 快捷键绑定
      local map = vim.keymap.set
      map("n", "<F5>", function()
        dap.continue()
      end, { desc = "Debug: Start/Continue" })
      map("n", "<F9>", function()
        dap.toggle_breakpoint()
      end, { desc = "Debug: Toggle Breakpoint" })
      map("n", "<F10>", function()
        dap.step_over()
      end, { desc = "Debug: Step Over" })
      map("n", "<F11>", function()
        dap.step_into()
      end, { desc = "Debug: Step Into" })
      map("n", "<S-F11>", function()
        dap.step_out()
      end, { desc = "Debug: Step Out" })
      map("n", "<F12>", function()
        require("dapui").toggle()
      end, { desc = "Debug: Toggle UI" })
      map("n", "<S-F5>", function()
        dap.terminate()
      end, { desc = "Debug: Terminate" })
    end,
  },

  {
    "jay-babu/mason-nvim-dap.nvim",
    opts = {
      ensure_installed = {
        "codelldb",
      },
    },
  },
}
