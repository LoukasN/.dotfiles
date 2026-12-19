import QtQuick
import Quickshell
import Quickshell.Io
import "../../Services/"
import "../../Settings/"
import "../../Common/"

Item {
    id: root
    implicitWidth: network.width
    implicitHeight: network.height

    required property PanelWindow parentWindow
    required property var networkMenu

    readonly property string tailnetIpText: {
        if (Tailscale.tailscaleUp)
            return "\n" + Tailscale.tailnetIp;
        return "";
    }

    readonly property string tailscaleText: {
        if (Tailscale.tailscaleUp)
            return " 󰖂";
        return "";
    }

    readonly property string text: {
        if (NetworkService.networkState === "wifi")
            return " (" + NetworkService.signalStrength + "%)" + tailscaleText;
        if (NetworkService.networkState === "ethernet")
            return "󰈀" + tailscaleText;
        return "⚠";
    }

    Text {
        id: network
        text: root.text
        color: NetworkService.networkState === "disconnected" ? Colors.critical : Colors.fg
        font.family: Appearance.font
        font.pixelSize: Appearance.fontSize
        font.weight: Font.Bold
    }

    InfoPopup {
        anchors.fill: parent
        parentWindow: root.parentWindow
        text: NetworkService.info + root.tailnetIpText
        enabled: true
    }

    MouseArea {
        cursorShape: Qt.PointingHandCursor
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                root.networkMenu.toggle();
            } else if (mouse.button === Qt.RightButton) {
                if (!openManagerProc.running)
                    openManagerProc.running = true;
            } else if (mouse.button === Qt.MiddleButton) {
                NetworkService.toggleWifi();
            }
        }
    }
    Process {
        id: openManagerProc
        command: ["nm-connection-editor"]
    }
}
