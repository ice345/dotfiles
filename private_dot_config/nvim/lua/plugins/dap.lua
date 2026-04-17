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

      -- 在调试开始时彻底禁用 focus.nvim
      dap.listeners.after.event_initialized["disable_focus"] = function()
        pcall(function()
          vim.cmd("FocusDisable") -- 设置 g:focus_disable = true
          vim.api.nvim_del_augroup_by_name("focus") -- 真正清除自动行为
        end)
      end

      -- 调试结束后重新启用 focus.nvim（使用 lazy.nvim 重新加载也可以）
      dap.listeners.before.event_terminated["enable_focus"] = function()
        pcall(function()
          require("focus").setup() -- 重新注册 autocmd
          vim.cmd("FocusEnable")
        end)
      end
      dap.listeners.before.event_exited["enable_focus"] = function()
        pcall(function()
          require("focus").setup()
          vim.cmd("FocusEnable")
        end)
      end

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
