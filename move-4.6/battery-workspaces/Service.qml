import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland

Item {
  id: root
  readonly property bool onBattery: source.text().trim() === "battery"
  property bool blanked: false
  property bool initialized: false
  property bool pending: false
  readonly property string helper: Quickshell.env("HOME") + "/.local/bin/rog-workspace-power"

  function schedule() {
    if (!initialized) return
    pending = true
    debounce.restart()
  }

  function setBlanked(value) {
    if (blanked === value) return
    blanked = value
    Hyprland.dispatch('hl.dsp.dpms({action = "' + (value ? "off" : "on") + '"})')
    schedule()
  }

  onOnBatteryChanged: {
    if (!onBattery) setBlanked(false)
    schedule()
  }

  Component.onCompleted: {
    initialized = true
    schedule()
  }

  Component.onDestruction: {
    if (blanked) Hyprland.dispatch('hl.dsp.dpms({action = "on"})')
    Quickshell.execDetached([helper, "--resume"])
  }

  FileView {
    id: source
    path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/omarchy/power-source"
    watchChanges: true
    blockLoading: true
    printErrors: false
    onFileChanged: reload()
  }

  IdleMonitor {
    enabled: root.onBattery
    timeout: 60
    respectInhibitors: true
    onIsIdleChanged: root.setBlanked(root.onBattery && isIdle)
  }

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (!root.onBattery) return
      if (["workspace", "workspacev2", "focusedmon", "activespecial", "movewindow", "fullscreen",
           "activewindowv2", "openwindow", "closewindow", "pin", "monitoradded", "monitorremoved"].includes(event.name))
        root.schedule()
    }
  }

  Timer {
    id: debounce
    interval: 60
    onTriggered: {
      if (sleeper.running) return
      root.pending = false
      sleeper.command = [root.helper, !root.onBattery ? "--resume" : root.blanked ? "--screen-off" : "--sync"]
      sleeper.running = true
    }
  }

  Process {
    id: sleeper
    onExited: if (root.pending) debounce.restart()
  }
}
