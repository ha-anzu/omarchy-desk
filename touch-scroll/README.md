# Touch scroll

When the workspace layout is scrolling, a one-finger sideways swipe moves the columns with the finger. A tap and a vertical drag still go to the app. The columns snap when the finger lifts.

Hyprland's `scroll_move` gesture only hears the trackpad. [hyprgrass](https://github.com/horriblename/hyprgrass) turns the touchscreen drag into that gesture. The swipe is registered only while the active workspace layout is scrolling, so a sideways swipe stays with the app on the other layouts.

`input.lua` belongs in the user Hyprland config (`~/.config/hypr/` on Omarchy, which loads after the defaults). It expects `libhyprgrass.so` at `~/.local/lib/hypr/libhyprgrass.so`.

The plugin has to be built for the same Hyprland commit. The binary is not in this repo.

The build that is on a machine still running Hyprland 0.56.2 is hyprgrass `8e605468cbf429791d61ddbfaeb14ff5e08fec3e` (v0.8.2) for commit `efb50993780079460b0cbed1363e2166a2de1d9f`.

Hyprland 0.57.2 commit `11cbc6c577b84ffb1edf4df3fc5b6128c3ae6947` pins hyprgrass `50e166017adc294c0c780c123022deebe99a4b05`. Use that checkout. Later hyprgrass commits follow later Hyprland commits. Do not build `main` for 0.57.2.

Do not load the 0.57 binary into a compositor that is still 0.56.2. Replace the file, then reboot. Reloading the old compositor will not run the new plugin. The move is [move-4.6](../move-4.6/).

```bash
git clone https://github.com/horriblename/hyprgrass
cd hyprgrass
git checkout 50e166017adc294c0c780c123022deebe99a4b05
meson setup build --buildtype=release
meson compile -C build
mkdir -p ~/.local/lib/hypr
cp build/src/libhyprgrass.so ~/.local/lib/hypr/
```

Sensitivity 4 makes the swipe claim the finger after about 40px. Border long-press resize is off.
