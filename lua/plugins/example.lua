-- lua/custom/plugins.lua
-- This file extends LazyVim with additional plugins

return {
  -- ToggleTerm: VSCode-style terminal
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      {
        "<A-Down>",
        function()
          require("toggleterm").toggle()
        end,
        desc = "Toggle terminal",
      },
    },
    config = function()
      require("toggleterm").setup({
        direction = "horizontal",
        size = 15,
        shade_terminals = true,
        start_in_insert = true,
      })
    end,
  },

  -- GitHub Copilot: AI coding assistant
  {
    "github/copilot.vim",
    config = function()
      vim.g.copilot_no_tab_map = true
      vim.api.nvim_set_keymap("i", "<C-J>", 'copilot#Accept("<CR>")', { silent = true, expr = true })
    end,
  },

  -- Telescope FZF native: faster fuzzy search
  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
    cond = vim.fn.executable("make") == 1,
  },

  -- Project management: auto-detect project root
  {
    "ahmedkhalf/project.nvim",
    config = function()
      require("project_nvim").setup({
        detection_methods = { "pattern", "lsp" },
        patterns = { ".git", "package.json", "Makefile", "pyproject.toml" },
      })
    end,
  },

  -- Commenting like VSCode: gc in normal/visual mode
  {
    "numToStr/Comment.nvim",
    config = function()
      require("Comment").setup()
    end,
  },

  -- Optional: smooth scrolling like VSCode
  {
    "karb94/neoscroll.nvim",
    config = function()
      require("neoscroll").setup()
    end,
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({
        filesystem = {
          filtered_items = {
            visible = false,
            hide_dotfiles = false,
            hide_gitignored = false,
          },
        },
      })
    end,
  },
}
