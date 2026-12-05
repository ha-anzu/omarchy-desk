# Touch scroll

When the workspace layout is scrolling, a one-finger sideways swipe moves the columns with the finger. A tap and a vertical drag still go to the app. The columns snap when the finger lifts.

Hyprland's `scroll_move` gesture only hears the trackpad. [hyprgrass](https://github.com/horriblename/hyprgrass) turns the touchscreen drag into that gesture. The swipe is registered only while the active workspace layout is scrolling, so a sideways swipe stays with the app on the other layouts.

`input.lua` belongs in the user Hyprland config (`~/.config/hypr/` on Omarchy, which loads after the defaults). It expects `libhyprgrass.so` at `~/.local/lib/hypr/libhyprgrass.so`.

The plugin has to be built for the same Hyprland commit. The binary is not in this repo.

Hyprland 0.56.2 (`efb50993780079460b0cbed1363e2166a2de1d9f`) used hyprgrass `8e605468cbf429791d61ddbfaeb14ff5e08fec3e`. Keep that binary as `libhyprgrass.so.0.56.2` if you still have it. Do not load it into 0.57.2.

Hyprland 0.57.2 commit `11cbc6c577b84ffb1edf4df3fc5b6128c3ae6947` pins hyprgrass `50e166017adc294c0c780c123022deebe99a4b05`. Use that checkout. Later hyprgrass commits follow later Hyprland commits. Do not build `main` for 0.57.2. The build needs `meson`, `ninja`, and `glm` (a header-only copy with a pkg-config file is enough).

Replacing `~/.local/lib/hypr/libhyprgrass.so` while Hyprland already has that path mapped leaves the old mapping in place. The next `hyprctl plugin load` of the same path then reports `missing apiver/init func` even though the new file exports `pluginAPIVersion` and `pluginInit`. Copy the new binary to a new path and load that, or start Hyprland again so it maps the new file. The move notes are in [move-4.6](../move-4.6/).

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
