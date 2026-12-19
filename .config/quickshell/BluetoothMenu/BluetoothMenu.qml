pragma ComponentBehavior: Bound

import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "../Common/"
import "../Services/"
import "../Settings/"

PopupMenu {
    id: menu

    required property var bluetoothMenu

    onVisibleChanged: if (visible) {
        focusedItem.focusedIndex = 0;
    }

    Item {
        id: focusedItem
        anchors.centerIn: parent
        focus: true

        property int focusedIndex: 0
        readonly property int columnCount: 1 + BluetoothService.devices.length

        implicitWidth: column.implicitWidth
        implicitHeight: column.implicitHeight

        Keys.onEscapePressed: menu.close()
        Keys.onUpPressed: focusedIndex = focusedIndex - 1 < 0 ? columnCount - 1 : focusedIndex - 1
        Keys.onDownPressed: focusedIndex = focusedIndex + 1 > columnCount - 1 ? 0 : focusedIndex + 1
        Keys.onReturnPressed: {
            activate(focusedIndex);
            menu.close();
        }

        function activate(index) {
            if (index === 0) {
                BluetoothService.togglePower();
                return;
            }
            const device = BluetoothService.devices[index - 1];
            if (!device)
                return;
            BluetoothService.toggleConnection(device.address);
        }

        ColumnLayout {
            id: column
            anchors.centerIn: parent
            spacing: Menus.menuButtonGap

            Rectangle {
                Layout.fillWidth: true
                implicitWidth: powerLabel.implicitWidth + powerLabel.font.pixelSize * Menus.menuButtonSpacingWidth / 16
                implicitHeight: powerLabel.implicitHeight + powerLabel.font.pixelSize * Menus.menuButtonSpacingHeight / 16
                radius: Appearance.radius
                color: focusedItem.focusedIndex === 0 ? Colors.hovered : powerMouse.containsMouse ? Colors.hovered : Colors.bg

                Text {
                    id: powerLabel
                    anchors.centerIn: parent
                    text: BluetoothService.powered ? "Disable Bluetooth" : "Enable Bluetooth"
                    color: Colors.fg
                    font.family: Appearance.font
                    font.pixelSize: Appearance.fontSize + 4
                }
                MouseArea {
                    id: powerMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: focusedItem.activate(0)
                }
            }

            Repeater {
                id: repeater
                model: BluetoothService.devices
                delegate: Rectangle {
                    id: button
                    required property int index
                    required property var modelData
                    Layout.fillWidth: true
                    implicitWidth: label.implicitWidth + label.font.pixelSize * Menus.menuButtonSpacingWidth / 16
                    implicitHeight: label.implicitHeight + label.font.pixelSize * Menus.menuButtonSpacingHeight / 16
                    radius: Appearance.radius
                    color: (index + 1) === focusedItem.focusedIndex ? Colors.hovered : mouseArea.containsMouse ? Colors.hovered : Colors.bg

                    Text {
                        id: label
                        anchors.centerIn: parent
                        text: parent.modelData.name + (parent.modelData.connected ? " ✓" : "")
                        color: parent.modelData.connected ? Colors.specialAccent : Colors.fg
                        font.family: Appearance.font
                        font.pixelSize: Appearance.fontSize + 4
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.WordWrap
                        width: parent.width + Menus.menuButtonSpacingWidth
                    }

                    MouseArea {
                        id: mouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            focusedItem.activate(parent.index + 1);
                            menu.close();
                        }
                    }
                }
            }
        }
    }

    IpcHandler {
        target: "bluetoothMenu"
        function toggle() {
            menu.toggle();
        }
    }
}
