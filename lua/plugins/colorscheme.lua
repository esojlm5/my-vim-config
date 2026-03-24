return {
  {
    "folke/tokyonight.nvim",
    name = "tokyonight",
    lazy = false, -- Load on startup
    priority = 1000, -- Load before other plugins
    config = function()
      require("tokyonight").setup({
        style = "storm", -- default variant
        transparent = false,
        styles = {
          sidebars = "dark",
          floats = "dark",
        },
      })
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  {
    "sainnhe/gruvbox-material",
    name = "gruvbox-material",
    config = function()
      -- Set background (optional: "hard", "medium", "soft")
      vim.g.gruvbox_material_background = "medium"
      vim.g.gruvbox_material_enable_bold = 1
      vim.g.gruvbox_material_enable_italic = 1
      vim.g.gruvbox_material_foreground = "material"
      vim.g.gruvbox_material_transparent_background = 1

      -- Load the colorscheme
      vim.cmd.colorscheme("gruvbox-material")
    end,
  },

  -- {
  --   "catppuccin/nvim",
  --   name = "catppuccin",
  --   priority = 1000,
  --   lazy = false, -- <- force it to load early
  --   config = function()
  --     require("catppuccin").setup({
  --       flavour = "macchiato",
  --       transparent_background = false,
  --       integrations = {
  --         treesitter = true,
  --         telescope = true,
  --         cmp = true,
  --       },
  --     })
  --     -- set this as default
  --     vim.cmd.colorscheme("catppuccin")
  --   end,
  -- },
}
