-- The breach saver hides the pointer. That flag is compositor state, so it
-- outlives the terminal if the process dies on a broken pipe. When the saver
-- window is gone, put the pointer back. A live saver on another output keeps
-- it hidden. Do not call hyprctl from the saver. Do not set cursor.invisible
-- true from anywhere else.
local nightcity_saver_class = "org.omarchy.screensaver"

local function nightcity_screensaver_open()
  for _, window in ipairs(hl.get_windows()) do
    if window.class == nightcity_saver_class then
      return true
    end
  end
  return false
end

function nightcity_restore_cursor()
  if nightcity_screensaver_open() then
    return
  end
  hl.config({ cursor = { invisible = false } })
end

hl.on("window.destroy", function(window)
  if window and window.class == nightcity_saver_class then
    nightcity_restore_cursor()
  end
end)
