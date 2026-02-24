return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    lazy = false,
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      name = {
        trailing_slash = true,
        use_filtered_colors = true,
      },
    },
    keys = {
      { "<leader>b", "<cmd>Neotree toggle<CR>", desc = "Open filetree on the left" },
    },
  }
}
