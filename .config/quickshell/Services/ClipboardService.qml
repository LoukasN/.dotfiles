pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root
    property var entries: []

    function label(entry) {
        return entry.replace(/^\d+\t/, "");
    }

    function refresh() {
        if (!listProc.running)
            listProc.running = true;
    }

    function copyEntry(entry) {
        decodeProc.command = ["sh", "-c", 'printf "%s\\n" "$1" | cliphist decode | wl-copy', "sh", entry];
        decodeProc.running = true;
    }

    function deleteEntry(entry) {
        deleteProc.command = ["sh", "-c", 'printf "%s\\n" "$1" | cliphist delete', "sh", entry];
        deleteProc.running = true;
    }

    function deleteAllEntries() {
        deleteAllProc.command = ["sh", "-c", "cliphist wipe"];
        deleteAllProc.running = true;
    }

    Process {
        id: listProc
        command: ["cliphist", "list"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.entries = text.split("\n").filter(line => line.length > 0);
            }
        }
    }

    Process {
        id: decodeProc
    }

    Process {
        id: deleteProc
        onExited: root.refresh()
    }

    Process {
        id: deleteAllProc
        onExited: root.refresh()
    }

    Component.onCompleted: refresh()
}
