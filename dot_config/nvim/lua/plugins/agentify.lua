-- agentify.nvim: inline ghost text from your Claude Code / Codex subscription login.
-- Loaded from the local checkout so edits in ~/Projects/agentify.nvim apply on restart.
return {
  {
    dir = "~/Projects/agentify.nvim",
    name = "agentify.nvim",
    event = "VeryLazy",
    opts = {
      provider = "auto", -- Claude first, then Codex; only subscription logins are used
      frontend = "extmark",
      debounce_ms = 175,
      providers = {
        claude = {
          model = "haiku", -- inline suggestions
          manual_model = "sonnet", -- :AgentifySuggest
        },
      },
      budget = {
        max_requests_per_hour = 300,
      },
      logging = { level = "debug" },
    },
    config = function(_, opts)
      require("agentify").setup(opts)

      local agentify = require("agentify")
      local map = vim.keymap.set

      -- Insert mode: ghost text
      map("i", "<C-l>", function()
        if not agentify.accept() then
          return "<C-l>"
        end
      end, { expr = true, desc = "Agentify accept suggestion / edit" })
      map("i", "<M-w>", agentify.accept_word, { desc = "Agentify accept word" })
      map("i", "<M-l>", agentify.accept_line, { desc = "Agentify accept line" })
      map("i", "<M-]>", agentify.dismiss, { desc = "Agentify dismiss" })

      -- Next-edit hints and predictions (insert + normal)
      map({ "i", "n" }, "<M-n>", function()
        if not agentify.jump() then
          agentify.accept_edit()
        end
      end, { desc = "Agentify jump to next edit / accept predicted edit" })

      -- Agent commands under <leader>ag
      map("n", "<leader>agf", agentify.fix, { desc = "Agentify fix diagnostic" })
      map({ "n", "x" }, "<leader>age", agentify.explain, { desc = "Agentify explain" })
      map("n", "<leader>aga", agentify.accept_edit, { desc = "Agentify accept predicted edit" })
      map("n", "<leader>agS", agentify.suggest, { desc = "Agentify suggest (manual, Sonnet)" })
      map("n", "<leader>ags", "<cmd>AgentifyStatus<cr>", { desc = "Agentify status" })
      map("n", "<leader>agc", "<cmd>AgentifyAgentCancel<cr>", { desc = "Agentify cancel agent task" })
      map("n", "<leader>agr", "<cmd>AgentifyBudgetReset<cr>", { desc = "Agentify reset budget" })
    end,
  },

  -- blink.cmp's own ghost text would draw over Agentify's; keep the menu, drop its ghost text.
  {
    "saghen/blink.cmp",
    optional = true,
    opts = {
      completion = { ghost_text = { enabled = false } },
    },
  },

  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>ag", group = "agentify", icon = "󰚩" },
      },
    },
  },
}
