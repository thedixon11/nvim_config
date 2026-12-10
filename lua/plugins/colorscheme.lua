return {
  -- Activate the theme in LazyVim (and configure it before it loads)
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "pastel-powerline" },
    init = function()
      require("pastel-powerline").setup({
        variant = "auto", -- "auto" (follows 'background') | "dark" | "light"
        transparent = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = false },
        },
      })
    end,
  },

  -- Starship-style powerline statusline
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = "pastel-powerline"
      opts.options.component_separators = { left = "", right = "" }
      opts.options.section_separators = {
        left = vim.fn.nr2char(0xe0b0), --  (same glyph Starship uses)
        right = vim.fn.nr2char(0xe0b2), --
      }
      opts.options.globalstatus = true
    end,
  },
}
