-- Keep VirtualTablet Server on screen. Tiling was placing it off the left
-- edge, and the QR code is a second window that has to stay visible to scan.
o.window("[Cc]om.sunnysidesoft.virtualtablet.server", { float = true })
o.window("[Cc]om.sunnysidesoft.virtualtablet.server", { center = true })
o.window("[Cc]om.sunnysidesoft.virtualtablet.server", { size = { 900, 700 } })
