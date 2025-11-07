
return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    local mytheme = require("lualine_theme")

    -- Apply it safely
    opts.options = opts.options or {}
    opts.options.theme = mytheme
    opts.options.component_separators = { left = "", right = "" }
    opts.options.section_separators = { left = "", right = "" }

    return opts
  end,
}

