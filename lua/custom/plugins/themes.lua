return {
  -- Indent guides with custom colors
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    lazy = false,
    opts = {
      indent = { char = "│", highlight = { "IblIndent" } },
      scope = { enabled = true, highlight = { "IblScope" } },
    },
    config = function(_, opts)
      require("ibl").setup(opts)
      vim.api.nvim_set_hl(0, "IblIndent", { fg = "#3e3e42", nocombine = true }) -- orange
      vim.api.nvim_set_hl(0, "IblScope",  { fg = "#00cc66", nocombine = true }) -- green
    end,
  },

  -- Enhanced VSCode theme with custom syntax highlighting
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("vscode").setup({
        style = "dark",
        transparent = false,
        italic_comments = true,
        underline_links = true,
        disable_nvimtree_bg = true,
      })
      require("vscode").load()

      -- Enhanced Python-specific syntax highlighting
      vim.api.nvim_set_hl(0, "@keyword.python", { fg = "#FF79C6", bold = true })  -- def, class, async
      vim.api.nvim_set_hl(0, "@function.python", { fg = "#DCDCAA", italic = true }) -- function names
      vim.api.nvim_set_hl(0, "@parameter.python", { fg = "#9CDCFE", italic = true }) -- parameters
      vim.api.nvim_set_hl(0, "@type.python", { fg = "#4EC9B0", bold = true })      -- class names
      vim.api.nvim_set_hl(0, "@string.python", { fg = "#CE9178" })                 -- strings
      vim.api.nvim_set_hl(0, "@number.python", { fg = "#B5CEA8" })                 -- numbers
      vim.api.nvim_set_hl(0, "@operator.python", { fg = "#D4D4D4" })               -- operators
      vim.api.nvim_set_hl(0, "@variable.python", { fg = "#9CDCFE" })               -- variables
      vim.api.nvim_set_hl(0, "@field.python", { fg = "#9CDCFE" })                  -- object fields
      vim.api.nvim_set_hl(0, "@comment.python", { fg = "#6A9955", italic = true }) -- comments

      -- Make built-in functions stand out
      vim.api.nvim_set_hl(0, "@function.builtin.python", { fg = "#D7BA7D", bold = true }) -- print, len, etc.

      -- Improved cursor and UI
      vim.api.nvim_set_hl(0, "Cursor", { fg = "#000000", bg = "#ffcc00" })
      vim.api.nvim_set_hl(0, "TermCursor", { fg = "#000000", bg = "#ffcc00" })
      vim.opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20"
      
      vim.opt.termguicolors = true
      vim.opt.cursorline = true
    end
  },

  -- Treesitter configuration for better syntax parsing
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "python", "lua", "vim" },
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = { enable = true },
      })
    end
  },
  -- Fixed Lualine with better directory coloring
  {
    'nvim-lualine/lualine.nvim',
    lazy = false,
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      -- Improved directory color hashing function
      local function get_workdir_color()
        local wd = vim.fn.getcwd()
        local hash = 0
        for i = 1, #wd do 
          hash = (hash * 31 + string.byte(wd, i)) % 2^32
        end
        
        local colors = {
          "#007acc", "#3e3e42", 
          "#179ff1", "#ff5555", "#ff8800", "#ffcc00", "#00cc66", 
          "#00cccc", "#cc66ff", "#ff66aa", "#ad7fa8", "#729fcf", "#ef2929"
        }
        
        return colors[(hash % #colors) + 1]
      end

      local function get_workdir_name()
        local n = vim.fn.fnamemodify(vim.fn.getcwd(), ':t')
        return (n ~= '' and n) or '[No Folder]'
      end

      local function get_lsp_name()
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        if not clients or #clients == 0 then return '' end
        return ' ' .. clients[1].name
      end

      require('lualine').setup {
        options = {
          theme = 'vscode',
          section_separators = { left = '', right = '' },
          component_separators = { left = '►', right = ''},
          globalstatus = true,
          icons_enabled = true,
        },
        sections = {
          lualine_a = {
            {
              'mode',
              color = function() 
                return { fg = '#FFFFFF', bg = get_workdir_color(), gui = 'bold' } 
              end,
              separator = { right = '' },
              icon = '',
            },
          },
          lualine_b = {
            { 'branch', icon = '', color = { fg = '#CCCCCC', bg = '#2d2d30' } },
            { 'diff', 
              symbols = { added = '  ', modified = ' ', removed = ' ' }, 
              color = { bg = '#2d2d30' },
              separator = { right = '┃' },
            },
          },
          lualine_c = {
            { 
              get_workdir_name, 
              icon = ' ', 
              color = function() 
                return { 
                  fg = get_workdir_color(), 
                  -- bg = '#2d2d30',
                  gui = 'bold'
                } 
              end 
            },
            { 'filename', 
              file_status = true, 
              symbols = { modified = ' ●', readonly = ' ', newfile = ' ✧' }, 
              color = { fg = '#CCCCCC' } 
            },
          },
          lualine_x = {
            { get_lsp_name, color = { fg = '#CCCCCC' } },
            { 'filetype', icons_enabled = true}, --color = { fg = '#CCCCCC' } },
          },
          lualine_y = {
            { 'progress', color = { fg = '#CCCCCC', bg = '#2d2d30' } },
          },
          lualine_z = {
            {
              'location',
              icon = '',
              color = function() 
                return { fg = '#FFFFFF', bg = get_workdir_color(), gui = 'bold' } 
              end,
              separator = { left = '' },
            },
          },
        },
        inactive_sections = {
          lualine_c = { { 'filename', color = { fg = '#777777' } } },
          lualine_x = { { 'location', color = { fg = '#777777' } } },
        },
        extensions = { 'nvim-tree', 'quickfix', 'fugitive', 'lazy' },
      }
    end,
  },
}
