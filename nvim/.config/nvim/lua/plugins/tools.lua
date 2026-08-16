return {
  { "jeffkreeftmeijer/vim-numbertoggle" },
  {
    "jpalardy/vim-slime",
    config = function()
      vim.g.slime_target = "tmux"
      vim.g.slime_default_config = {
        socket_name = "default",
        target_pane = ":.2",
      }
      vim.g.slime_dont_ask_default = 1
      vim.keymap.set("x", "<leader>r", "<Plug>SlimeRegionSend", { silent = true })
    end,
  },
}
