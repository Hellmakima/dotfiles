return {
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>e", false },
    },
    opts = {
      explorer = { enabled = false, replace_netrw = false },
      picker = {
        sources = {
          files = { hidden = true },
          grep = { hidden = true },
          git_files = { hidden = true },
        },
      },
    },
  },
}
