-- Wallust-generated colors for Neovim
-- Source this with: local wallust = require("wallust_colors")
-- Then call: wallust.apply()

local M = {}

M.colors = {
  background = "#1A1D23",
  foreground = "#9B9FA9",
  color0 = "#111317",
  color1 = "#F8747E",
  color2 = "#75AD47",
  color3 = "#D09214",
  color4 = "#50A4E9",
  color5 = "#CC83E3",
  color6 = "#00B298",
  color7 = "#ADB0BB",
  color8 = "#576176",
  color9 = "#FAA5AB",
  color10 = "#A5CD84",
  color11 = "#EFBD58",
  color12 = "#8DC3F1",
  color13 = "#DEAEED",
  color14 = "#27FFDF",
  color15 = "#CACCD3",
}

-- Apply the colorscheme
function M.apply()
  vim.cmd("hi clear")
  
  local hi = function(group, opts)
    local cmd = "highlight " .. group
    if opts.fg then cmd = cmd .. " guifg=" .. opts.fg end
    if opts.bg then cmd = cmd .. " guibg=" .. opts.bg end
    if opts.style then cmd = cmd .. " gui=" .. opts.style end
    vim.cmd(cmd)
  end
  
  -- Base highlights
  hi("Normal", { fg = M.colors.foreground, bg = M.colors.background })
  hi("Comment", { fg = M.colors.color8, style = "italic" })
  hi("Constant", { fg = M.colors.color3 })
  hi("String", { fg = M.colors.color2 })
  hi("Character", { fg = M.colors.color2 })
  hi("Number", { fg = M.colors.color3 })
  hi("Boolean", { fg = M.colors.color3 })
  hi("Float", { fg = M.colors.color3 })
  hi("Identifier", { fg = M.colors.color4 })
  hi("Function", { fg = M.colors.color4 })
  hi("Statement", { fg = M.colors.color5 })
  hi("Conditional", { fg = M.colors.color5 })
  hi("Repeat", { fg = M.colors.color5 })
  hi("Label", { fg = M.colors.color5 })
  hi("Operator", { fg = M.colors.color6 })
  hi("Keyword", { fg = M.colors.color5 })
  hi("Exception", { fg = M.colors.color1 })
  hi("PreProc", { fg = M.colors.color6 })
  hi("Type", { fg = M.colors.color3 })
  hi("Special", { fg = M.colors.color6 })
  hi("Error", { fg = M.colors.color1, bg = M.colors.background })
  hi("Todo", { fg = M.colors.color3, bg = M.colors.background, style = "bold" })
  
  -- UI elements
  hi("StatusLine", { fg = M.colors.foreground, bg = M.colors.color8 })
  hi("StatusLineNC", { fg = M.colors.color8, bg = M.colors.background })
  hi("VertSplit", { fg = M.colors.color8, bg = M.colors.background })
  hi("LineNr", { fg = M.colors.color8 })
  hi("CursorLineNr", { fg = M.colors.color4 })
  hi("CursorLine", { bg = M.colors.color0 })
  hi("Visual", { bg = M.colors.color8 })
  hi("Search", { fg = M.colors.background, bg = M.colors.color3 })
  hi("IncSearch", { fg = M.colors.background, bg = M.colors.color4 })
  hi("Pmenu", { fg = M.colors.foreground, bg = M.colors.color8 })
  hi("PmenuSel", { fg = M.colors.background, bg = M.colors.color4 })
  hi("TabLine", { fg = M.colors.color8, bg = M.colors.background })
  hi("TabLineFill", { bg = M.colors.background })
  hi("TabLineSel", { fg = M.colors.foreground, bg = M.colors.color8 })
end

return M
