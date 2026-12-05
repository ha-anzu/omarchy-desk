# Move to Omarchy 4.6

The packages are installed. The running desktop is still the previous Hyprland until a reboot. This folder is the list of what has to move with it, and the pieces that were only on the machine.

The Night City theme stays in [ha-anzu/omarchy-cyberpunk](https://github.com/ha-anzu/omarchy-cyberpunk). Do not re-run its `install.sh` to finish this move.

## What already happened

Omarchy `4.5.0-3` was updated to `4.6.0-1` with `omarchy update -y`. The update exited 0. It did not reboot.

| Piece | Before | Installed now | Running until reboot |
|---|---|---|---|
| Omarchy | 4.5.0-3 | 4.6.0-1 | the new packages |
| Hyprland | 0.56.2-4 (`efb50993780079460b0cbed1363e2166a2de1d9f`) | 0.57.2-12 (`11cbc6c577b84ffb1edf4df3fc5b6128c3ae6947`) | 0.56.2 |
| Kernel | 7.2.15-1-omarchy | linux-omarchy 7.3.6-11 | 7.2.15-1-omarchy |
| NVIDIA | nvidia-open-dkms 620.73.04 | linux-omarchy-nvidia-open 7.3.6-11 | the old module |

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

[touch-scroll](../touch-scroll/) is the one-finger column swipe. Its plugin binary is still built for Hyprland 0.56.2. The pin for 0.57.2 is in that README. Do not load the new binary into the session that is still running 0.56.2.

## Leave out

Official wallpapers, the compiled pointer, `libhyprgrass.so`, and `cp2077-sixel` are not in this repo. A full restore copy of the machine's config, including those, was taken before this was published.
