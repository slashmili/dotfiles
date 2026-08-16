-- Elixir extras on top of LazyVim's default nvim-lspconfig (already
-- installed by LazyVim -- this just extends its opts rather than declaring
-- a competing config function). Treesitter parsers install on demand, no
-- explicit ensure_installed needed.
return {
  {
    "neovim/nvim-lspconfig",
    opts = function()
      vim.lsp.enable("expert")
      vim.lsp.config("expert", {
        settings = {
          workspaceSymbols = { minQueryLength = 0 },
        },
      })
    end,
  },
  {
    "vim-test/vim-test",
    keys = {
      { "<leader>t", "<cmd>TestNearest<CR>", desc = "Run nearest test" },
    },
    config = function()
      local function ElixirPryTransform(cmd)
        if cmd:match("^mix test") then
          local modified_cmd = cmd:gsub("^mix%s*", "")
          return "MIX_ENV=test iex --dbg pry -S mix do " .. modified_cmd .. " --trace + run -e 'System.halt'"
        end
        return cmd
      end
      vim.g["test#custom_transformations"] = { elixir = ElixirPryTransform }
      vim.g["test#transformation"] = "elixir"
      vim.g["test#strategy"] = "neovim"
    end,
  },
}
