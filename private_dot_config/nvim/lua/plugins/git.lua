return {
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>gg",
        function()
          Snacks.lazygit()
        end,
        desc = "LazyGit",
      },
    },
  },
  {
    "lewis6991/gitsigns.nvim",
    opts = function(_, opts)
      opts = opts or {}
      opts.on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, {
            buffer = bufnr,
            desc = desc,
            silent = true,
          })
        end

        map("n", "]h", function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            gs.nav_hunk("next")
          end
        end, "Next git hunk")

        map("n", "[h", function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            gs.nav_hunk("prev")
          end
        end, "Previous git hunk")

        map("n", "<leader>ghp", gs.preview_hunk, "Preview git hunk")
        map("n", "<leader>ghs", gs.stage_hunk, "Stage git hunk")
        map("n", "<leader>ghr", gs.reset_hunk, "Reset git hunk")
        map("v", "<leader>ghs", function()
          gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage selected git hunk")
        map("v", "<leader>ghr", function()
          gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset selected git hunk")
        map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo stage git hunk")
        map("n", "<leader>ghb", function()
          gs.blame_line({ full = true })
        end, "Git blame line")
        map("n", "<leader>ghd", gs.diffthis, "Diff current file")
        map("n", "<leader>ghD", function()
          gs.diffthis("~")
        end, "Diff current file against HEAD")
        map("n", "<leader>ght", gs.toggle_deleted, "Toggle deleted lines")
      end
    end,
  },
}
