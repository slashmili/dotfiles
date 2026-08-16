-- On Omarchy: dynamically load whatever theme `omarchy theme set` currently
-- has active, so the live theme-following keeps working. We deliberately
-- read the state file at runtime instead of committing its contents, so
-- the current theme is never tracked in this repo. This file replaces the
-- symlink Omarchy itself creates at this path -- Stow's directory-folding
-- leaves every other Omarchy-owned nvim file untouched.
local omarchy_theme = vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua")

if vim.fn.filereadable(omarchy_theme) == 1 then
  local ok, spec = pcall(dofile, omarchy_theme)
  if ok then
    return spec
  end
end

-- Not on Omarchy (e.g. Fedora) -- fall back to the old static theme.
return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
}
