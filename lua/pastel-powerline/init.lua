local M = {}

---@class PastelPowerlineOptions
M.defaults = {
  variant = "auto", -- "auto" (follows 'background'), "dark" or "light"
  transparent = false, -- no background on Normal / sidebars / floats
  dim_inactive = false,
  styles = {
    comments = { italic = true },
    keywords = { italic = false },
    functions = {},
    variables = {},
  },
  ---@type fun(hl: table<string, table>, c: table)|nil
  on_highlights = nil,
}

M.options = vim.deepcopy(M.defaults)

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", {}, M.defaults, opts or {})
end

function M.load()
  local o = M.options
  if o.variant ~= "auto" then
    vim.o.background = o.variant
  end
  local c, variant = require("pastel-powerline.palette").get()

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true
  vim.g.colors_name = "pastel-powerline"
  vim.g.pastel_powerline_variant = variant

  local groups = require("pastel-powerline.highlights").get(c, o)
  if o.on_highlights then
    o.on_highlights(groups, c)
  end
  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  -- :terminal colors
  local term = {
    c.black, c.rose, c.teal, c.peach, c.blue, c.purple, c.navy, c.fg_dark,
    c.comment, c.rose, c.teal, c.peach, c.blue2, c.purple, c.blue, c.fg,
  }
  for i, color in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

return M
