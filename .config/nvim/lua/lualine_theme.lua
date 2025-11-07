local colors = {
  black        = "#1b1d2b",
  white        = "#ffffff",
  red          = "#ff6b6b",
  green        = "#a3be8c",
  blue         = "#81a1c1",
  yellow       = "#ebcb8b",
  gray         = "#888888",
  darkgray     = "#222222",
  lightgray    = "#333333",
  inactivegray = "#444444",
}

local theme = {
  normal = {
    a = { bg = colors.gray, fg = colors.black, gui = "bold" },
    b = { bg = colors.darkgray, fg = colors.white },
    c = { bg = colors.lightgray, fg = colors.gray },
  },
  insert = {
    a = { bg = colors.gray, fg = colors.black, gui = "bold" },
    b = { bg = colors.darkgray, fg = colors.white },
    c = { bg = colors.lightgray, fg = colors.gray },
  },
  visual = {
    a = { bg = colors.gray, fg = colors.black, gui = "bold" },
    b = { bg = colors.darkgray, fg = colors.white },
    c = { bg = colors.lightgray, fg = colors.gray },
  },
  replace = {
    a = { bg = colors.gray, fg = colors.black, gui = "bold" },
    b = { bg = colors.darkgray, fg = colors.white },
    c = { bg = colors.lightgray, fg = colors.gray },
  },
  command = {
    a = { bg = colors.gray, fg = colors.black, gui = "bold" },
    b = { bg = colors.darkgray, fg = colors.white },
    c = { bg = colors.lightgray, fg = colors.gray },
  },
  inactive = {
    a = { bg = colors.darkgray, fg = colors.gray, gui = "bold" },
    b = { bg = colors.darkgray, fg = colors.gray },
    c = { bg = colors.darkgray, fg = colors.gray },
  },
}

return theme
