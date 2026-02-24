return {
  {
    "nvim-mini/mini.pick",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      window = {
        config = function()
          local height = math.floor(0.4 * vim.o.lines)
          local width = math.floor(0.618 * vim.o.columns)

          return {
            anchor = 'NW',
            height = height,
            width = width,
            row = math.floor(0.5 * (vim.o.lines - height)),
            col = math.floor(0.5 * (vim.o.columns - width)),
          }
        end
      },
    },
    keys = {
      { "<C-f>", "<cmd>Pick grep_live<CR>", desc = "Find in files" },
      { "<C-p>", "<cmd>Pick files<CR>",     desc = "Pick current directory files" },
      { "<C-b>", "<cmd>Pick buffers<CR>",   desc = "Go to open buffers" },
    },
  },
}
