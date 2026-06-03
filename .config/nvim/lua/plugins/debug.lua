return {
  -- 1. Le client DAP (Debug Adapter Protocol) de base
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require("dap")

      -- Raccourcis clavier pour le débogage (Basic)
      vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
      vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Start/Continue Debug" })
      vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "Step Into" })
      vim.keymap.set("n", "<leader>do", dap.step_over, { desc = "Step Over" })
    end,
  },

  -- 2. L'interface graphique (UI) pour le débogueur
  {
    "rcarriga/nvim-dap-ui",
    dependencies = { 
      "mfussenegger/nvim-dap", 
      "nvim-neotest/nvim-nio" -- DÉPENDANCE OBLIGATOIRE MAINTENANT
    },
    config = function()
      local dap, dapui = require("dap"), require("dapui")
      dapui.setup()

      -- Ouvre/Ferme l'interface automatiquement quand on lance/arrête le debug
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
  },

  -- 3. Mason pour installer automatiquement les débogueurs (ex: codelldb pour C++)
  {
    "jay-babu/mason-nvim-dap.nvim",
    dependencies = {
      "williamboman/mason.nvim",
      "mfussenegger/nvim-dap",
    },
    opts = {
      -- Installe automatiquement le débogueur C++
      ensure_installed = { "codelldb" },
      handlers = {}, 
    },
  },
}
