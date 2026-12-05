-- A movie does not move the pointer, so the battery blank (60s) and the
-- lock (5 min) would otherwise fire. Telegram's player lives in the app
-- window rather than a fullscreen one, so that window stays awake while
-- it is focused. Fullscreen and video-typed windows stay awake too.
-- The saver must not hold an inhibitor, or the lock timer never elapses.
-- Fullscreen apps stay awake, except the cyberdeck dashboard. Matching it
-- here latches the seat inhibitor on, and a later idle_inhibit=none rule
-- does not release that latch.
o.window({ fullscreen = true, class = "negative:cyberdeck" }, { idle_inhibit = "always" })
o.window({ content = "video" }, { idle_inhibit = "always" })
o.window("org.telegram.desktop", { idle_inhibit = "focus" })
o.window("org.omarchy.screensaver", { idle_inhibit = "none" })
o.window("cyberdeck", { idle_inhibit = "none" })
