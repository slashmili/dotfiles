-- gitsigns.nvim and nvim-lspconfig already ship with LazyVim -- only the
-- git tools LazyVim doesn't include by default live here.
return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
      "sindrets/diffview.nvim",
    },
    keys = {
      { "<leader>g", "<cmd>Neogit<CR>", desc = "Open Neogit" },
    },
    config = true,
  },
  {
    "FabijanZulj/blame.nvim",
    opts = {
      blame_options = { "-w" },
    },
  },
}
