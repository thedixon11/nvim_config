-- Palette taken straight from the Starship "pastel-powerline" preset:
--   purple #9A348E  rose #DA627D  peach #FCA17D
--   blue   #86BBD8  teal #06969A  navy  #33658A
-- `*_bg` colors are the exact Starship segment backgrounds (used for the
-- statusline "pills"). The plain names are tuned variants that stay readable
-- when used as *text* on the editor background.
local M = {}

M.dark = {
  -- surfaces
  bg = "#0f1923",
  bg_dark = "#0b131b",
  bg_float = "#122030",
  bg_highlight = "#18293a",
  bg_visual = "#1f4160",
  bg_search = "#33658A",
  border = "#2a4156",
  fg = "#dde6ee",
  fg_dark = "#a9bccb",
  fg_gutter = "#3a5266",
  comment = "#5d7a91",
  black = "#0b131b",
  white = "#ffffff",

  -- Starship segment colors (exact)
  purple_bg = "#9A348E",
  rose_bg = "#DA627D",
  peach_bg = "#FCA17D",
  blue_bg = "#86BBD8",
  teal_bg = "#06969A",
  navy_bg = "#33658A",

  -- Text-friendly accents
  purple = "#D27AC8",
  rose = "#E8708A",
  rose_soft = "#E9A9B8",
  peach = "#FCA17D",
  blue = "#86BBD8",
  blue2 = "#A9D3EA",
  teal = "#3FC1C4",
  navy = "#5E9CC7",

  -- semantic
  error = "#E8708A",
  warn = "#FCA17D",
  info = "#86BBD8",
  hint = "#3FC1C4",
  ok = "#3FC1C4",

  diff_add = "#10302f",
  diff_change = "#172c3f",
  diff_delete = "#3a1a26",
  diff_text = "#244a68",
}

M.light = {
  bg = "#fbf5f1",
  bg_dark = "#f3ebe6",
  bg_float = "#f6efea",
  bg_highlight = "#f0e6e0",
  bg_visual = "#d3e3ee",
  bg_search = "#bcd6e8",
  border = "#d9cdc6",
  fg = "#24323f",
  fg_dark = "#4a5d6e",
  fg_gutter = "#c5b9b2",
  comment = "#8a9aa8",
  black = "#0b131b",
  white = "#ffffff",

  purple_bg = "#9A348E",
  rose_bg = "#DA627D",
  peach_bg = "#FCA17D",
  blue_bg = "#86BBD8",
  teal_bg = "#06969A",
  navy_bg = "#33658A",

  purple = "#9A348E",
  rose = "#C24463",
  rose_soft = "#B04A64",
  peach = "#C9622F",
  blue = "#2F7FA8",
  blue2 = "#3B8DB8",
  teal = "#067F83",
  navy = "#33658A",

  error = "#C24463",
  warn = "#C9622F",
  info = "#2F7FA8",
  hint = "#067F83",
  ok = "#067F83",

  diff_add = "#d8efe9",
  diff_change = "#dce8f2",
  diff_delete = "#f6d9de",
  diff_text = "#bcd6e8",
}

---@param variant? "dark"|"light"
function M.get(variant)
  variant = variant or (vim.o.background == "light" and "light" or "dark")
  return M[variant], variant
end

return M
