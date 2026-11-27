local is_linux = vim.uv.os_uname().sysname == "Linux"

return {
  "milanglacier/minuet-ai.nvim",
  enabled = is_linux,
  event = { "FileType", "InsertEnter" },
  cmd = "Minuet",
  config = function()
    local defaults = require("minuet.config")
    local request_timeout = 2.5

    local mistral_preset = {
      provider = "openai_fim_compatible",
      context_window = 512,
      n_completions = 1,
    }

    require("minuet").setup {
      provider = mistral_preset.provider,
      context_window = mistral_preset.context_window,
      n_completions = mistral_preset.n_completions,
      request_timeout = request_timeout,
      throttle = 750,
      debounce = 250,
      presets = {
        openrouter = {
          provider = "openai_compatible",
          context_window = defaults.context_window,
          n_completions = defaults.n_completions,
        },
        codestral_mistral = mistral_preset,
      },
      provider_options = {
        openai_compatible = {
          api_key = "OPENROUTER_API_KEY",
          end_point = "https://openrouter.ai/api/v1/chat/completions",
          model = "deepseek/deepseek-v4-flash",
          name = "OpenRouter",
          optional = {
            max_tokens = 56,
            top_p = 0.9,
            provider = {
              sort = "latency",
            },
            reasoning_effort = "none",
          },
        },
        openai_fim_compatible = {
          api_key = "MISTRAL_API_KEY",
          end_point = "https://api.mistral.ai/v1/fim/completions",
          model = "codestral-latest",
          name = "Codestral via Mistral FIM",
          stream = true,
          template = defaults.default_fim_template,
          get_text_fn = {
            no_stream = function(response)
              return response.choices[1].message.content
            end,
            stream = function(response)
              return response.choices[1].delta.content
            end,
          },
          optional = { max_tokens = 56 },
        },
      },
      virtualtext = {
        auto_trigger_ft = { "*" },
        auto_trigger_ignore_ft = {
          "yaml",
          "help",
          "gitrebase",
          "hgcommit",
          "svn",
          "cvs",
        },
        show_on_completion_menu = true,
        keymap = {
          accept = "<C-h>",
          accept_line = "<M-i>",
          accept_word = "<M-w>",
          prev = "<A-[>",
          next = "<A-]>",
          dismiss = "<A-e>",
        },
      },
    }
  end,
}
