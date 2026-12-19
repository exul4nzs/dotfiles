---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "chadracula-evondev",

  --🔧 Enable transparency
  transparency = true,
  hl_override = {
    Comment = {
      fg = "#949cbb", -- Brighter cool slate-lavender (try "#a6adc8" if you want even brighter)
      italic = true,
    },
    ["@comment"] = {
      fg = "#949cbb",
      italic = true,
    },
  },
}

-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--   tabufline = {
--   },
-- }

return M
