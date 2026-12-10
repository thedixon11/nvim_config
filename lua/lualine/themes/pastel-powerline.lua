-- Lualine theme that mirrors the Starship prompt:
--   purple -> (peach) ... blue -> teal -> navy
-- lualine_a changes color with the mode, everything else keeps the gradient.
local c = require("pastel-powerline.palette").get()

local function pill(bg, fg)
  return { fg = fg, bg = bg }
end

local rest = {
  b = pill(c.peach_bg, c.black), -- git branch (same color as Starship's git segment)
  c = { fg = c.fg_dark, bg = c.bg_dark },
  x = pill(c.blue_bg, c.black),
  y = pill(c.teal_bg, c.white),
  z = pill(c.navy_bg, c.white), -- clock / location (Starship's "♥ time" segment)
}

local function mode(bg, fg)
  return vim.tbl_extend("force", { a = { fg = fg, bg = bg, gui = "bold" } }, rest)
end

return {
  normal = mode(c.purple_bg, c.white),
  insert = mode(c.teal_bg, c.white),
  visual = mode(c.peach_bg, c.black),
  replace = mode(c.rose_bg, c.black),
  command = mode(c.blue_bg, c.black),
  terminal = mode(c.navy_bg, c.white),
  inactive = {
    a = { fg = c.comment, bg = c.bg_dark },
    b = { fg = c.comment, bg = c.bg_dark },
    c = { fg = c.comment, bg = c.bg_dark },
    x = { fg = c.comment, bg = c.bg_dark },
    y = { fg = c.comment, bg = c.bg_dark },
    z = { fg = c.comment, bg = c.bg_dark },
  },
}
