# Next session

The 2026-12-05 reboot is done. The running session is Hyprland 0.57.2 at `11cbc6c` on kernel `7.3.6-11-omarchy`. Read [README.md](README.md) section "What the reboot did" before repeating any step below. Do not rebuild hyprgrass, do not replace the lock service, and do not reboot again unless a check in that section has failed.

The steps under "Order of work" are the record of how the move was done. Follow them only to repair a failed check.

The theme repo is ha-anzu/omarchy-cyberpunk. This repo is ha-anzu/omarchy-desk. Personal pieces stay here. Theme behavior stays there. Do not force-push either one.

A restore copy from before this document was written is at `~/Backups/omarchy-4.6-2026-12-05` on the machine. It includes the Hyprland config, the Omarchy config, the 0.56.2 `libhyprgrass.so`, the pointer, the official wallpapers, and the Omarchy 4.6 lock and polkit sources. If that directory is missing, stop and say so. Do not invent a new backup by refreshing or reinstalling.

## Hard stops

- Do not run the theme `install.sh`, `omarchy theme install`, `omarchy theme set`, `omarchy refresh`, `omarchy bar reset`, or `omarchy bar defaults`.
- Do not edit `/usr/share/omarchy`. Reading it is fine.
- Do not enable a second frame, lock, or polkit plugin. The live ids are `hanzu.frame`, `hanzu.lock`, and `hanzu.polkit`.
- Do not lock the session. Preview with `omarchy-shell lock preview` and leave with `hidePreview`. Do not restart the shell while the session is locked.
- Do not set `cursor.invisible`. Do not `hyprctl reload` to change the pointer.
- Do not `hyprctl reload` or restart Hyprland after swapping `libhyprgrass.so` while `hyprctl version` still says 0.56.2.
- Do not reboot until the new plugin is installed on disk and the lock patch dry-run has been dealt with. Then ask. The reboot command is `omarchy system reboot`, and only after a yes.
- Do not commit wallpapers, compiled binaries, a serial, a hostname, a home path, an email, an output name, or a panel scale.

This shell is not a TTY. `sudo` cannot ask for a password here. When a password is required, open a visible foot window and let the user type it. `pkexec` is for the case where there is no terminal.

## Order of work

### 1. See which Hyprland is actually running

```bash
omarchy version
pacman -Q hyprland linux-omarchy linux-omarchy-nvidia-open
uname -r
hyprctl version | head -4
```

If the package is 0.57.2 and `hyprctl version` is still 0.56.2, the reboot has not happened. That is the expected start. If both already say 0.57.2, skip the rebuild's "do not reload" rule and instead fix whatever failed to load.

Confirm `~/.config/omarchy/shell.json` still has bar id `hanzu.bar`, idle lock 300, screensaver 0, and the four hanzu plugins. If the bar was dropped, restore it from the backup's `config/omarchy/shell.json`, not from `shell.json.nightcity-bak`.

### 2. Rebuild hyprgrass for 0.57.2

Headers commit must be `11cbc6c577b84ffb1edf4df3fc5b6128c3ae6947` (`/usr/include/hyprland/src/version.h`). The matching hyprgrass commit is `50e166017adc294c0c780c123022deebe99a4b05`. Do not check out a later commit.

Install `meson` and `ninja` if they are missing. That needs the user's password in a foot window.

```bash
git clone https://github.com/horriblename/hyprgrass
cd hyprgrass
git checkout 50e166017adc294c0c780c123022deebe99a4b05
meson setup build --buildtype=release
meson compile -C build
```

Copy the existing `~/.local/lib/hypr/libhyprgrass.so` next to itself as `libhyprgrass.so.0.56.2` if that copy is not already in the backup. Then install `build/src/libhyprgrass.so` to `~/.local/lib/hypr/libhyprgrass.so`.

Do not reload Hyprland while the running compositor is 0.56.2.

The Lua in `~/.config/hypr/input.lua` already loads that path. Leave the sensitivity at 4, leave `resize_on_border_long_press` false, and leave the slate gestures below the touch-scroll block.

### 3. Refresh the lock patch

Copy `/usr/share/omarchy/shell/plugins/lock` to a temp directory. Dry-run `fingerprint-verdict.patch` from the theme repo against it.

The patch did not apply clean on the day of the update: `FingerprintModel.js` was skipped on the path, and one `Service.qml` hunk failed. Update the patch so a dry run is clean. The verdicts to keep are DENIED / ACCESS DENIED in red, and MATCH / ACCESS GRANTED in cyan.

Do not replace `~/.config/omarchy/plugins/hanzu.lock/Service.qml` until the temp copy has those lines and `LockView.qml` is still the 1 px plate. Then copy the service files, restart the shell only if the session is unlocked, and preview. If the preview is wrong, put the backup's `hanzu.lock` back.

Do the same diff for polkit. Keep one agent. The plate stays 1 px with no glow.

### 4. Frames on battery

`hanzu.frame` already hides and stops polling when `power-source` is `battery`. The published `nightcity.frame` does not. If you publish that behavior, generalize it. Do not write a panel scale into the theme. Do not divide IPC `at` and `size` by the output scale. Do not enable `nightcity.frame` beside `hanzu.frame`.

Confirm the layer namespace `nightcity-frame` exists on AC after a shell restart. On battery the overlay stays hidden. Do not restart the shell while locked.

### 5. Ask, then reboot

Tell the user, in one short message, that the plugin is in place and the lock patch state is known. Ask for the reboot. On yes, run `omarchy system reboot`.

### 6. After the machine is back

- `uname -r` is `7.3.6-11-omarchy`.
- `hyprctl version` is 0.57.2 at `11cbc6c`.
- `hyprctl configerrors` is empty. If it is not, fix the user files under `~/.config/hypr`. Do not refresh them.
- Hyprgrass loads. On a scrolling layout, one finger sideways moves the columns. A tap and a vertical drag still reach the app.
- The bar matches [shell/bar-layout.json](shell/bar-layout.json).
- The frame layer is present on AC.
- The pointer is visible and is `nightcity` at size 32.
- `nvidia` is loaded from the packaged open module. Do not install `nvidia-open-dkms`.
- Limine is the first boot entry. Windows Boot Manager is still listed. Do not restore the old boot order unless Limine failed.

If the compositor will not start, boot the snapshot from Limine and restore `~/.config/hypr` and `libhyprgrass.so.0.56.2` from the backup. Do not reinstall Omarchy.

### 7. Record what changed

Update this folder and the theme's `CHANGES.md` and `NOTES.md` with what the reboot actually did. Commit on `main` and push. No amend, no force-push. Scan the diff for home paths, hostnames, emails, serials, output names, panel scale, and compiled blobs before the commit.
