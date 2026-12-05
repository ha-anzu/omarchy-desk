# Move to Omarchy 4.6

The packages are installed, and the machine has been rebooted onto them. This folder is the list of what had to move, and the pieces that were only on the machine.

The Night City theme stays in [ha-anzu/omarchy-cyberpunk](https://github.com/ha-anzu/omarchy-cyberpunk). Do not re-run its `install.sh` to finish this move.

## What already happened

Omarchy `4.5.0-3` was updated to `4.6.0-1` with `omarchy update -y`. The update exited 0. It did not reboot.

| Piece | Before | After the reboot |
|---|---|---|
| Omarchy | 4.5.0-3 | 4.6.0-1 |
| Hyprland | 0.56.2-4 (`efb50993780079460b0cbed1363e2166a2de1d9f`) | 0.57.2-12 (`11cbc6c577b84ffb1edf4df3fc5b6128c3ae6947`) |
| Kernel | 7.2.15-1-omarchy | 7.3.6-11-omarchy |
| NVIDIA | nvidia-open-dkms 620.73.04 | linux-omarchy-nvidia-open, `nvidia` loaded from the packaged module |

Limine was added as the first UEFI entry. Windows Boot Manager is still in the list. The NVIDIA module for the new kernel is `nvidia.ko.zst` under that kernel's `extramodules`. `dkms` was removed as an orphan after the packaged module replaced it.

The Night City bar, idle times, and the `hanzu.lock`, `hanzu.frame`, `hanzu.polkit`, and `hanzu.battery-workspaces` plugins were still in place after the update restarted the shell.

## What this folder holds

| Path | What it is |
|---|---|
| [PLAN.md](PLAN.md) | The full list: keep, rebuild, port, and leave alone |
| [AGENT.md](AGENT.md) | The runbook for the next session. Start there |
| [battery-workspaces/](battery-workspaces/) | Blanks the panel after 60 seconds of idle, only on battery |
| [power/](power/) | AC and battery scripts: refresh rate, shader handoff, workspace sleep |
| [hypr/](hypr/) | The Hyprland blocks that are not part of the theme repo |
| [shell/bar-layout.json](shell/bar-layout.json) | The bar, the idle times, and which plugins stay on |

[touch-scroll](../touch-scroll/) is the one-finger column swipe. The binary for this Hyprland is hyprgrass `50e166017adc294c0c780c123022deebe99a4b05`. The previous binary is kept beside it as `libhyprgrass.so.0.56.2`.

## What the reboot did

`hyprctl version` is 0.57.2 at `11cbc6c`. `hyprctl configerrors` was empty after the plugin load. The packaged `nvidia` module is loaded. The frame layer `nightcity-frame` is present while the machine is on AC. The pointer config is theme `nightcity` at size 32, and `cursor:invisible` is false. The bar id is still `hanzu.bar`. Idle lock is 300 and the screensaver is 0. `hanzu.lock`, `hanzu.polkit`, `hanzu.frame`, and `hanzu.battery-workspaces` stay enabled. `nightcity.frame` stays off.

Hyprgrass exports `pluginAPIVersion` and `pluginInit`. Loading the new file over the path the running compositor had already mapped from the 0.56.2 binary returns `missing apiver/init func`, and that mapping stays. A copy at a new path loads. The next Hyprland process loads `~/.local/lib/hypr/libhyprgrass.so` directly. The glass was not swiped in this check.

The lock service is the 4.6 stock file plus `fingerprint-verdict.patch`. The plate is still 1 px. The patch dry-run against the packaged lock service is clean. The polkit agent was not replaced. The idle timer locked the session during the check, so the lock was not previewed again and the shell was not restarted.

## Leave out

Official wallpapers, the compiled pointer, `libhyprgrass.so`, and `cp2077-sixel` are not in this repo. A full restore copy of the machine's config, including those, was taken before this was published.
