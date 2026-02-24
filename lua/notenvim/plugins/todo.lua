return {
  -- Highlight marked comments just like in Obsidian
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
  },
  keys = {
    { "]t", require("todo-comments").jump_next(), desc = "Next todo comment" },
    { "[t", require("todo-comments").jump_prev(), desc = "Previous todo comment" },
  },
}
