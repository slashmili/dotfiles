-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Swap Close window from SUPER+W to SUPER+Q (was: SUPER+W, SUPER+Q was unbound).
hl.unbind("SUPER + W")
o.bind("SUPER + Q", "Close window", hl.dsp.window.close())

-- Move Toggle workspace layout from SUPER+L to SUPER+SHIFT+L (SUPER+SHIFT+L
-- was unbound). CTRL+L is left free -- it was never a default binding.
hl.unbind("SUPER + L")
o.bind("SUPER + SHIFT + L", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Repurpose SUPER+SHIFT+X (was: X.com webapp) as the Voxtype mode toggle:
-- opens the Dictate picker (Default/Command) when idle, stops recording
-- immediately when already recording. See omarchy-voxtype-mode-toggle.
hl.unbind("SUPER + SHIFT + X")
o.bind("SUPER + SHIFT + X", "Voxtype dictate/stop", "omarchy-voxtype-mode-toggle")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- macOS-style text editing: CTRL+A moves to beginning of line, SUPER+A
-- selects all. Mirrors the down/up-split synthetic key trick Omarchy's own
-- default/hypr/bindings/clipboard.lua uses for SUPER+C/V/X, including the
-- 50ms gap that works around Hyprland send_key_state sometimes leaving
-- synthetic key state stuck/repeating.
local function send_key_once(mods, key)
  -- 'mods' must be a string, even when there's no modifier to send -- Hyprland
  -- rejects nil with "hl.send_key_state: 'mods' field is required and must
  -- be a string".
  mods = mods or ""
  return function()
    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "down" }))
    hl.timer(function()
      hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "up" }))
    end, { timeout = 50, type = "oneshot" })
  end
end

local function active_window_is_terminal()
  local window = hl.get_active_window()
  if not window then
    return false
  end
  for _, tag in ipairs(window.tags or {}) do
    if tag:gsub("%*$", "") == "terminal" then
      return true
    end
  end
  return false
end

-- Leave terminals alone: CTRL+A already means beginning-of-line there via
-- readline, and vim uses it to increment a number, so re-inject the
-- original chord unchanged instead of forcing Home.
o.bind("CTRL + A", "Beginning of line", function()
  if active_window_is_terminal() then
    send_key_once("CTRL", "A")()
  else
    send_key_once(nil, "Home")()
  end
end)

o.bind("SUPER + A", "Select all", send_key_once("CTRL", "A"))

-- Leave terminals alone: CTRL+E already means end-of-line there via
-- readline, and vim uses it to scroll, so re-inject the original chord
-- unchanged instead of forcing End.
o.bind("CTRL + E", "End of line", function()
  if active_window_is_terminal() then
    send_key_once("CTRL", "E")()
  else
    send_key_once(nil, "End")()
  end
end)

-- SUPER+N sends CTRL+N (New), same universal-shortcut trick as
-- default/hypr/bindings/clipboard.lua's SUPER+C/V/X.
o.bind("SUPER + N", "New", send_key_once("CTRL", "N"))

-- Leave terminals alone: CTRL+N already means next-history there via
-- readline, and vim uses it for autocomplete, so re-inject the original
-- chord unchanged instead of forcing Down.
o.bind("CTRL + N", "Down", function()
  if active_window_is_terminal() then
    send_key_once("CTRL", "N")()
  else
    send_key_once(nil, "Down")()
  end
end)

-- Leave terminals alone: CTRL+P already means previous-history there via
-- readline, and vim uses it for autocomplete, so re-inject the original
-- chord unchanged instead of forcing Up.
o.bind("CTRL + P", "Up", function()
  if active_window_is_terminal() then
    send_key_once("CTRL", "P")()
  else
    send_key_once(nil, "Up")()
  end
end)

-- SUPER+F sends CTRL+F (Find), same universal-shortcut trick as
-- default/hypr/bindings/clipboard.lua's SUPER+C/V/X.
-- Was: SUPER+F = Full screen (default), now overridden.
hl.unbind("SUPER + F")
o.bind("SUPER + F", "Find", send_key_once("CTRL", "F"))

-- Leave terminals alone: CTRL+F already means forward-char there via
-- readline, and vim uses it to page down, so re-inject the original chord
-- unchanged instead of forcing Right.
o.bind("CTRL + F", "Forward character", function()
  if active_window_is_terminal() then
    send_key_once("CTRL", "F")()
  else
    send_key_once(nil, "Right")()
  end
end)

-- SUPER+B sends CTRL+B, same universal-shortcut trick as
-- default/hypr/bindings/clipboard.lua's SUPER+C/V/X.
o.bind("SUPER + B", "Send Ctrl+B", send_key_once("CTRL", "B"))

-- Leave terminals alone: CTRL+B already means backward-char there via
-- readline (and is your tmux prefix2), and vim uses it to page up, so
-- re-inject the original chord unchanged instead of forcing Left.
o.bind("CTRL + B", "Backward character", function()
  if active_window_is_terminal() then
    send_key_once("CTRL", "B")()
  else
    send_key_once(nil, "Left")()
  end
end)

-- SUPER+D sends CTRL+D, same universal-shortcut trick as
-- default/hypr/bindings/clipboard.lua's SUPER+C/V/X.
o.bind("SUPER + D", "Send Ctrl+D", send_key_once("CTRL", "D"))

-- Leave terminals alone: CTRL+D already means EOF/logout there in the
-- shell, and vim uses it to scroll half a page down, so re-inject the
-- original chord unchanged instead of forcing Delete.
o.bind("CTRL + D", "Delete forward", function()
  if active_window_is_terminal() then
    send_key_once("CTRL", "D")()
  else
    send_key_once(nil, "Delete")()
  end
end)

-- Runs a list of { mods, key } synthetic presses back to back, each waiting
-- for the previous one's up event before starting (same 50ms-gap trick as
-- send_key_once, chained). Used where there's no single key for the macOS
-- action -- e.g. "delete to end of line" is really "select to end of line,
-- then delete".
local function send_key_sequence(steps)
  local function run(i)
    if i > #steps then
      return
    end
    local step = steps[i]
    local mods = step.mods or ""
    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = step.key, state = "down" }))
    hl.timer(function()
      hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = step.key, state = "up" }))
      hl.timer(function()
        run(i + 1)
      end, { timeout = 50, type = "oneshot" })
    end, { timeout = 50, type = "oneshot" })
  end
  return function()
    run(1)
  end
end

-- Leave terminals alone: CTRL+K already means kill-to-end-of-line there via
-- readline, so re-inject the original chord unchanged instead of running
-- the select+delete macro.
o.bind("CTRL + K", "Delete to end of line", function()
  if active_window_is_terminal() then
    send_key_once("CTRL", "K")()
  else
    send_key_sequence({ { mods = "SHIFT", key = "End" }, { key = "Delete" } })()
  end
end)
