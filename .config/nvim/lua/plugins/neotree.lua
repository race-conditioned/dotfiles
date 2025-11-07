-- In ~/.config/nvim/lua/plugins/neotree.lua


return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = function(_, opts)
    opts.tab_colors = {
      active = { fg = "#ffffff", bg = "#111111" },
      inactive = { fg = "#888888", bg = "#111111" },
    }
    return opts
  end,
}
