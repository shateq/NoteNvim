return {
  {
    "jiaoshijie/undotree",
    keys = {
      { "<leader>u", "<cmd>lua require('undotree').toggle()<cr>" },
    },
  },
  { "nvim-mini/mini.pick", version = "*" },
  {
    "goolord/alpha-nvim",
    enabled = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      -- todo custom theme
      require "alpha".setup(require "alpha.themes.startify".config)
    end
  }
}
