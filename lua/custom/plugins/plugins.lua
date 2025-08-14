-- ~/.config/nvim/lua/custom/plugins.lua
return {

  {
    "DaikyXendo/nvim-material-icon",
    -- config = function()
    -- Optional: Add configuration for the plugin here
    -- require('nvim-material-icon').setup()
    -- end,
  },

  {
    "mcookly/bidi.nvim",
    lazy = false,
    config = function()
      require("bidi").setup {
        create_user_commands = true, -- Generate user commands to enable and disable bidi-modedefault_base_direction
        default_base_direction = "LR", -- Options: 'LR' and 'RL'
        intuitive_delete = true, -- Swap <DEL> and <BS> when using a keymap contra base direction
      }
    end,
  },


  
  -- Tree Icon
  {
    "ibhagwan/fzf-lua",
    -- optional for icon support
    dependencies = { "nvim-tree/nvim-web-devicons" },
    -- or if using mini.icons/mini.nvim
    -- dependencies = { "echasnovski/mini.icons" },
    opts = {},
  },

  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
        { "nvim-lua/plenary.nvim" },
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
        },
    },
    winopts = {
      preview = { default = "bat" },
    },

    keys = {
        { "<leader>/",  '<cmd>Telescope current_buffer_fuzzy_find<cr>', desc = "Buffer search", },
        { "<leader>fb", '<cmd>Telescope buffers<cr>',                   desc = "Buffers", },
        { "<leader>fc", '<cmd>Telescope git_commits<cr>',               desc = "Commits", },
        { "<leader>ff", '<cmd>Telescope find_files<cr>',                desc = "Find All Files", },
        { "<C-p>",      '<cmd>Telescope git_files<cr>',                 desc = "Git files", },
        { "<leader>fh", '<cmd>Telescope help_tags<cr>',                 desc = "Help", },
        { "<leader>fj", '<cmd>Telescope command_history<cr>',           desc = "History", },
        { "<leader>fk", '<cmd>Telescope keymaps<cr>',                   desc = "Keymaps", },
        { "<leader>fl", '<cmd>Telescope lsp_references<cr>',            desc = "Lsp References", },
        { "<leader>fo", '<cmd>Telescope oldfiles<cr>',                  desc = "Old files", },
        { "<leader>fr", '<cmd>Telescope live_grep<cr>',                 desc = "Ripgrep", },
        { "<leader>fs", '<cmd>Telescope grep_string<cr>',               desc = "Grep String", },
        { "<leader>ft", '<cmd>Telescope treesitter<cr>',                desc = "Treesitter", },
    },
    config = function()
        local telescope = require("telescope")
        telescope.setup({
            pickers = {
                live_grep = {
                    file_ignore_patterns = { 'node_modules', '.git', '.venv' },
                    additional_args = function(_)
                        return { "--hidden" }
                    end
                },
                find_files = {
                    file_ignore_patterns = { 'node_modules', '.git', '.venv' },
                    hidden = true
                }

            },
            extensions = {
                "fzf"
            },
        })
        telescope.load_extension("fzf")
    end,
  },
  

  

  { 'echasnovski/mini.nvim', version = false },

  { "nvzone/volt", lazy = true },

  {
    "nvzone/minty",
    lazy = false,
    cmd = { "Shades", "Huefy" },
    config = function()
      require("minty").setup({
        vim.keymap.set(
          {"n", "v"},
          "<leader>cs",
          function()
            require("minty.shades").open()
          end,
          { desc = "Open Shades" }
        ),
        vim.keymap.set(
          {"n", "v"},
          "<leader>ct",
          function()
            require("minty.huefy").open()
          end,
          { desc = "Open huefy" }
        )
      })
    end,
  }
}
