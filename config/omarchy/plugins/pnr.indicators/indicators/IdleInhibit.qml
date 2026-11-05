import QtQuick
import Quickshell.Io
import qs.Ui

BarIndicator {
  id: root

  property string blockers: ""

  active: blockers !== ""
  activeText: "󰈈"
  inactiveText: "󰈈"
  activeTooltipText: "Idle blocked by: " + blockers
  inactiveTooltipText: "Nothing is blocking idle"

  function refresh() {
    if (!root.bar || probe.running) return
    probe.running = true
  }

  onBarChanged: refresh()
  Component.onCompleted: refresh()

  Connections {
    target: root.indicatorHost
    ignoreUnknownSignals: true
    function onRefreshRequested() { root.refresh() }
  }

  Timer {
    interval: 15000
    running: true
    repeat: true
    onTriggered: root.refresh()
  }

  Process {
    id: probe
    command: ["bash", "-c", "systemd-inhibit --list --json=short | jq -r '[.[] | select(.mode == \"block\" and (.what | contains(\"idle\"))) | .who + \" (\" + .why + \")\"] | join(\", \")'"]
    stdout: StdioCollector {
      onStreamFinished: root.blockers = text.trim()
    }
  }
}
