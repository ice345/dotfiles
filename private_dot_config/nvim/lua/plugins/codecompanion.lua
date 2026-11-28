return {
  {
    "olimorris/codecompanion.nvim",
    cmd = {
      "CodeCompanion",
      "CodeCompanionActions",
      "CodeCompanionChat",
      "CodeCompanionCLI",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    keys = {
      {
        "<leader>ac",
        "<cmd>CodeCompanionChat Toggle<cr>",
        mode = { "n", "v" },
        desc = "Codex chat",
      },
      {
        "<leader>aC",
        "<cmd>CodeCompanionActions<cr>",
        mode = { "n", "v" },
        desc = "CodeCompanion actions",
      },
      {
        "<leader>aX",
        "<cmd>CodeCompanionCLI<cr>",
        desc = "Codex CLI",
      },
      {
        "<leader>ao",
        "<cmd>CodeCompanionChat adapter=ollama_gemma4<cr>",
        mode = { "n", "v" },
        desc = "Local Ollama Gemma 4 chat",
      },
    },
    opts = {
      adapters = {
        http = {
          ollama_gemma4 = function()
            return require("codecompanion.adapters").extend("ollama", {
              name = "ollama_gemma4",
              formatted_name = "Ollama Gemma 4 (local)",
              schema = {
                model = {
                  default = "gemma4-neovim:12b-it-qat",
                },
              },
            })
          end,
          opts = {
            show_model_choices = true,
          },
        },
        acp = {
          codex = function()
            return require("codecompanion.adapters").extend("codex", {
              defaults = {
                -- Reuse the authentication already configured by `codex login`.
                auth_method = "chat-gpt",
              },
            })
          end,
        },
      },
      interactions = {
        -- ACP adapters are supported by the chat interaction.
        chat = {
          adapter = "codex",
          keymaps = {
            -- Enter sends in insert mode; these normal-mode keys remain as
            -- an explicit fallback for scrolling and reviewing responses.
            send = {
              modes = { n = { "<CR>", "<C-s>" }, i = { "<CR>", "<C-s>" } },
            },
          },
          opts = {
            completion_provider = "blink",
          },
        },
        cli = {
          agent = "codex",
          agents = {
            codex = {
              cmd = "codex",
              args = {},
              description = "OpenAI Codex CLI",
              provider = "terminal",
            },
          },
        },
      },
      display = {
        action_palette = {
          provider = "snacks",
        },
        chat = {
          start_in_insert_mode = true,
          show_header_separator = false,
          show_context = true,
          show_token_count = true,
          show_tools_processing = true,
          window = {
            -- Use a real right-side split so the chat never covers the code.
            layout = "vertical",
            position = "right",
            full_height = true,
            width = 0.34,
            height = 0.8,
            border = "rounded",
            opts = {
              breakindent = true,
              linebreak = true,
              wrap = true,
              winfixwidth = true,
            },
          },
        },
      },
    },
  },
}
