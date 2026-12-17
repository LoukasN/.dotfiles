pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io

Singleton {
    id: root
    property string activeWindowTitle: ""
    property var keyboardLayouts: []
    property int layoutIndex: 0
    property bool fullscreenWindow: false

    function isScreenFullscreen(screen) {
        const monitor = Hyprland.monitorFor(screen);
        return monitor && monitor.activeWorkspace ? monitor.activeWorkspace.hasFullscreen : false;
    }

    Process {
        id: layoutProc
        command: ["sh", "-c", "hyprctl devices -j"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const keyboards = JSON.parse(this.text).keyboards;
                const keyboard = keyboards.find(k => k.main) ?? keyboards[0];
                root.keyboardLayouts = keyboard.layout.split(",").map(s => s.trim());
                root.layoutIndex = keyboard.active_layout_index ?? 0;
            }
        }
    }

    Connections {
        target: Hyprland

        function onRawEvent(event) {
            if (event.name === "moveworkspace" || event.name === "focusedmon" || event.name === "monitoradded" || event.name === "monitorremoved") {
                Hyprland.refreshWorkspaces();
                Hyprland.refreshMonitors();
            }

            if (event.name === "activewindow") {
                const parts = event.data.split(",");
                root.activeWindowTitle = parts.slice(1).join(",");
            }

            if (event.name === "closewindow") {
                root.activeWindowTitle = "";
            }

            if (event.name === "activelayout") {
                layoutProc.running = true;
            }

            if (event.name === "fullscreen") {
                if (Hyprland.focusedWorkspace) {
                    root.fullscreenWindow = Hyprland.focusedWorkspace.hasFullscreen;
                }
            }
        }
    }
}
