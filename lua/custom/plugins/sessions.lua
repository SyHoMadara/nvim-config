return {
  -- Session Management
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    config = function()
      -- Optional: register the session group with which-key
      -- require("which-key").register({
      --   q = {
      --     name = "Session", -- this shows up as "+Session" under <leader> in which-key
      --   }
      -- }, { prefix = "<leader>" })
      --
      -- -- Setup persistence
      -- require("persistence").setup({})

      -- Key mappings
      vim.keymap.set("n", "<leader>qs", function()
        require("persistence").load()
      end, { desc = "Load Session from ." })

      vim.keymap.set("n", "<leader>qS", function()
        require("persistence").select()
      end, { desc = "Select Session" })

      vim.keymap.set("n", "<leader>ql", function()
        require("persistence").load({ last = true })
      end, { desc = "Load Last Session" })

      vim.keymap.set("n", "<leader>qd", function()
        require("persistence").stop()
      end, { desc = "Stop save session on exit" })
    end,
  },
  -- Workspaces
  {
    "natecraddock/workspaces.nvim",
    lazy = false,
    config = function()
      require("workspaces").setup {
        -- path to a file to store workspaces data in
        -- on a unix system this would be ~/.local/share/nvim/workspaces
        path = vim.fn.stdpath "data" .. "/workspaces",

        -- to change directory for nvim (:cd), or only for window (:lcd)
        -- deprecated, use cd_type instead
        -- global_cd = true,

        -- controls how the directory is changed. valid options are "global", "local", and "tab"
        --   "global" changes directory for the neovim process. same as the :cd command
        --   "local" changes directory for the current window. same as the :lcd command
        --   "tab" changes directory for the current tab. same as the :tcd command
        --
        -- if set, overrides the value of global_cd
        cd_type = "global",

        -- sort the list of workspaces by name after loading from the workspaces path.
        sort = true,

        -- sort by recent use rather than by name. requires sort to be true
        mru_sort = true,

        -- option to automatically activate workspace when opening neovim in a workspace directory
        auto_open = true,

        -- option to automatically activate workspace when changing directory not via this plugin
        -- set to "autochdir" to enable auto_dir when using :e and vim.opt.autochdir
        -- valid options are false, true, and "autochdir"
        auto_dir = false,

        -- enable info-level notifications after adding or removing a workspace
        notify_info = true,
        hooks = {
          --  add = {""}
          open = { "NvimTreeToggle" },
        },
      }
    end,
  },

  -- Python Virtual Environment Selector
  {
    "linux-cultist/venv-selector.nvim",
    dependencies = {
      "neovim/nvim-lspconfig",
      "mfussenegger/nvim-dap",
      "mfussenegger/nvim-dap-python", --optional
      { "nvim-telescope/telescope.nvim", branch = "0.1.x", dependencies = { "nvim-lua/plenary.nvim" } },
    },
    lazy = false,
    branch = "regexp", -- This is the regexp branch, use this for the new version
    keys = {
      { "<leader>vn", "<cmd>VenvSelect<cr>" },
    },
    ---@type venv-selector.Config
    opts = {
      -- Your settings go here
      stay_on_this_version = true,
    },
  },

  -- Auto Save
  {
    "pocco81/auto-save.nvim",
    lazy = false,
    enabled = false, -- start auto-save when the plugin is loaded (i.e. when your package manager loads it)
    execution_message = {
      message = function() -- message to print on save
        return ("AutoSave: saved at " .. vim.fn.strftime "%H:%M:%S")
      end,
      dim = 0.18, -- dim the color of `message`
      cleaning_interval = 1250, -- (milliseconds) automatically clean MsgArea after displaying `message`. See :h MsgArea
    },
    trigger_events = { },
    -- trigger_events = { "InsertLeave", "TextChanged" }, -- vim events that trigger auto-save. See :h events
    -- function that determines whether to save the current buffer or not
    -- return true: if buffer is ok to be saved
    -- return false: if it's not ok to be saved
    condition = function(buf)
      local fn = vim.fn
      local utils = require "auto-save.utils.data"

      if fn.getbufvar(buf, "&modifiable") == 1 and utils.not_in(fn.getbufvar(buf, "&filetype"), {}) then
        return true -- met condition(s), can save
      end
      return false -- can't save
    end,
    write_all_buffers = false, -- write all buffers when the current one meets `condition`
    debounce_delay = 135, -- saves the file at most every `debounce_delay` milliseconds
    callbacks = { -- functions to be executed at different intervals
      enabling = nil, -- ran when enabling auto-save
      disabling = nil, -- ran when disabling auto-save
      before_asserting_save = nil, -- ran before checking `condition`
      before_saving = nil, -- ran before doing the actual save
      after_saving = nil, -- ran after doing the actual save
    },
  },

  {
    "SyHoMadara/work-session.nvim",
    dependencies = {
      "natecraddock/workspaces.nvim",
      "linux-cultist/venv-selector.nvim"
    },
    lazy = false,
    config = function()
      -- Add error handling
      local ok, err = pcall(function()
        require("work_session").setup({
          -- your config here
        })
        vim.keymap.set("n", "<leader>ws", "<cmd>WorkSession<CR>", {desc = "Open Work Session"})
      end)
      
      if not ok then
        vim.notify("Failed to load work-session: " .. tostring(err), vim.log.levels.ERROR)
      end
    end
  },
}
