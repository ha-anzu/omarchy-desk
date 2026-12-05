-- On battery, drop the glitch shader and animations and keep damage tracking
-- and VFR on, so a still screen costs no GPU work. The power script writes
-- ~/.local/state/omarchy/power-source. This block is read when Hyprland loads
-- the config, so a power change applies on the next reload.
local power_source_handle = io.open((os.getenv("HOME") or "") .. "/.local/state/omarchy/power-source", "r")
if power_source_handle then
  local power_source = power_source_handle:read("*l")
  power_source_handle:close()
  if power_source == "battery" then
    hl.config({
      general = { border_size = 1 },
      decoration = { screen_shader = "", blur = { enabled = false } },
      animations = { enabled = false },
      debug = { damage_tracking = 2, vfr = true },
    })
  end
end
