# What has to move

Cause: `omarchy update -y` on 2026-12-05 took the machine from Omarchy 4.5.0-3 and Hyprland 0.56.2 to Omarchy 4.6.0-1 and Hyprland 0.57.2. The new kernel is linux-omarchy 7.3.6-11. The session that is on screen was started before that, so it is still Hyprland 0.56.2 on kernel 7.2.15 until reboot.

Hyprland 0.57 drops the old config format. This machine already uses Lua, so that cut does not rewrite `~/.config/hypr`. Plugins and the lock service are the parts that were compiled or copied against the old release.

## Do not do these

- Do not run `install.sh` from omarchy-cyberpunk.
- Do not run `omarchy theme install`, `omarchy theme set`, or `omarchy refresh`.
- Do not run `omarchy bar reset` or `omarchy bar defaults`. Reset switches the bar back to `omarchy.bar`. Defaults drops the district widget and the city clocks.
- Do not restore `shell.json.nightcity-bak` over the live bar.
- Do not enable `nightcity.frame`, `nightcity.lock`, or `nightcity.polkit` while `hanzu.frame`, `hanzu.lock`, and `hanzu.polkit` are enabled.
- Do not `hyprctl reload` after replacing `libhyprgrass.so`, while the running compositor is still 0.56.2. The new plugin will not load there. The old one is already mapped.
- Do not reboot until the new plugin is on disk and the lock patch has been checked.
- Do not lock the session to test the lock screen. Use `omarchy-shell lock preview`, then `hidePreview`.
- Do not set `cursor.invisible`, and do not `hyprctl reload` just to change the pointer.
- Do not put official wallpapers, compiled blobs, a serial, a hostname, a home path, an email, an output name, or a panel scale into either repo.

## Keep, already on the machine

These survived the package update. The next session protects them. It does not reinstall them.

| Piece | Where it lives |
|---|---|
| Bar `hanzu.bar`, drag off | `shell.json`, clone of `omarchy.bar` with `canReorder` false |
| Districts | `nightcity.workspaces` on the left. Callsigns continue past DECK |
| Clock | `NC  dd.MM  HH:mm`, alt `CHOOM  dddd  dd.MM.yyyy  HH:mm` |
| Idle | lock 300, screensaver 0 |
| Frames | `hanzu.frame`, namespace `nightcity-frame` |
| Lock and polkit plates | `hanzu.lock`, `hanzu.polkit`. Stock `omarchy.lock` and `omarchy.polkit` stay disabled |
| Glitch | `cp2077.frag`, quiet windows 8.0 s and 12.5 s, key `Super+Shift+Alt+G` via `o.rebind` |
| Pointer | theme `nightcity`, size 32 |
| Walls | `cp2077-walls`. Official art stays in the local wallpaper directory, not in git |
| Saver | `~/.config/omarchy/bin/omarchy-screensaver` must stay executable. Idle does not launch it |
| Menu | Package and AUR rows stay. The theme's menu file is comments only and must not replace this |
| GTK, Starship, tmux, btop, fcitx | already on the Night City palette. User templates win over stock |

The bar layout in [shell/bar-layout.json](shell/bar-layout.json) is the picture to restore if a later step drops widgets.

## Rebuild before reboot

### Touch scroll

`~/.local/lib/hypr/libhyprgrass.so` was built for Hyprland 0.56.2 commit `efb50993780079460b0cbed1363e2166a2de1d9f`, hyprgrass `8e605468cbf429791d61ddbfaeb14ff5e08fec3e`.

The installed headers are Hyprland 0.57.2 commit `11cbc6c577b84ffb1edf4df3fc5b6128c3ae6947`. hyprgrass pins that commit to `50e166017adc294c0c780c123022deebe99a4b05`. Later hyprgrass commits target later Hyprland commits, including the hyprlang removal. Do not build `main`.

`meson` and `ninja` are not installed. Installing them needs a password in a visible terminal. This shell is not a TTY.

Build into a new file. Keep the 0.56.2 binary until the new one exists. Copy the new one over `~/.local/lib/hypr/libhyprgrass.so` only after that, and do not reload the running compositor. The 0.57.2 process loads it at the next login.

The Lua that loads it is the touch-scroll block plus the slate gestures in `input.lua`. Sensitivity is 4. Border long-press resize is off. The one-finger swipe is registered only while the active workspace layout is scrolling. Three-finger swipe, bottom-edge swipe, and three-finger tap belong to the slate script. Leave both.

### Boot and graphics

The new kernel needs a reboot. Limine is Boot0001 and is first. The previous order was the generic UEFI OS entry, then Windows. Do not put the old order back unless the new entry fails to boot.

`linux-omarchy-nvidia-open` replaced `nvidia-open-dkms`. Do not install the dkms package again.

## Port after the packages, before calling it done

### Lock fingerprint lines

`plugin/nightcity.lock/fingerprint-verdict.patch` in the theme repo does not apply cleanly to the Omarchy 4.6 lock service. A dry run against `/usr/share/omarchy/shell/plugins/lock` skipped `FingerprintModel.js` because of the path, applied most of `Service.qml` with offsets, and failed one hunk (the old line 574).

The live `hanzu.lock` service is the copy from before this update, plus the verdict lines. It is still what the running shell uses. Do not overwrite it with the raw 4.6 file. Refresh the patch so it applies to the 4.6 service, keep the 1 px plate, and preview. Do not lock the session.

`hanzu.polkit` has also drifted from the 4.6 stock agent. Same rule: diff first, keep the 1 px plate, do not enable both agents.

### Frames on battery

The live `hanzu.frame` stops polling and hides the overlay when `~/.local/state/omarchy/power-source` says `battery`. The published `nightcity.frame` does not. The published copy is otherwise the same. Carry the battery pause into the live plugin without writing a panel scale or an output name into the theme repo. Do not divide client `at` and `size` by monitor scale.

### Slate reader

`bin/cp2077-slate` in the theme repo now matches the machine: one accelerometer child, left alive until the read returns, parked instead of killed when the folio comes back. Terminals in the class list get the touch keyboard, because foot does not ask for one. Do not kill that child.

## Scripts that are not in the theme

| Script | Role |
|---|---|
| `power/rog-power-mode` | Watches the charger, writes `power-source`, applies panel and keyboard light |
| `power/rog-display-power` | 120 Hz on AC, 60 Hz on battery. Do not install `extras/monitors-60hz.lua` |
| `power/rog-workspace-power` | Pauses hidden desks and follows the battery blank |
| `battery-workspaces/` | Shell service. 60 s idle on battery calls DPMS off. `respectInhibitors` is true |

`hypr/stay-awake.lua`, `hypr/cursor-restore.lua`, `hypr/tablet.lua`, and `hypr/battery-shader.lua` are the blocks that live in the user Hyprland config and are not the theme's marked blocks.

## Check after reboot

- `hyprctl version` reports 0.57.2, commit `11cbc6c`.
- `hyprctl configerrors` is empty.
- `hl.plugin.hyprgrass` loads from `~/.local/lib/hypr/libhyprgrass.so`.
- A scrolling workspace follows a one-finger sideways swipe. A tap and a vertical drag still go to the app.
- The frame layer `nightcity-frame` is up on AC and hidden on battery.
- The bar is still `hanzu.bar` with the layout in `shell/bar-layout.json`.
- Lock preview shows the 1 px plate. The session was not locked to find out.
- The pointer is visible, theme `nightcity`, size 32.
- The new kernel is `7.3.6-11-omarchy` and the NVIDIA module loads.
- Limine is still first. Windows is still listed.
