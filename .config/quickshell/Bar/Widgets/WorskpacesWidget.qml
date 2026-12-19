import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import "../../Services/"
import "../../Settings/"

RowLayout {
    id: root
    required property var screen
    Repeater {
        model: {
            const monitor = Hyprland.monitorFor(root.screen);
            if (!monitor) {
                return [];
            }
            return Hyprland.workspaces.values.filter(ws => ws.monitor === monitor && ws.id > 0);
        }

        delegate: Item {
            id: worskpaceButton
            required property var modelData
            property bool isActive: Hyprland.focusedWorkspace?.id === modelData.id
            property bool hovered: mouseArea.containsMouse

            implicitWidth: Bar.buttonWidth
            implicitHeight: Bar.barHeight

            Rectangle {
                anchors.fill: parent
                color: worskpaceButton.hovered ? Colors.hovered : Colors.barBg
                anchors.topMargin: Bar.barHeight * 0.1
                anchors.bottomMargin: Bar.barHeight * 0.1
            }

            Rectangle {
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                width: Bar.buttonWidth
                height: Bar.barHeight * 0.1
                color: Colors.specialAccent
                visible: worskpaceButton.isActive
            }

            Text {
                anchors.centerIn: parent
                text: worskpaceButton.modelData.id
                color: Colors.fg
                font.family: Appearance.font
                font.pixelSize: worskpaceButton.isActive ? Appearance.fontSize + 1 : Appearance.fontSize
                font.weight: Font.Bold
            }

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: worskpaceButton.modelData.activate()
            }
        }
    }
}
