import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import "../Services/"
import "../Settings/"

PanelWindow {
    id: root
    visible: false
    color: "transparent"

    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand

    anchors {
        top: true
        right: true
        left: true
        bottom: true
    }

    Item {
        id: focusedItem
        anchors.fill: parent
        focus: true

        Keys.onEscapePressed: root.visible = false
        Keys.onDeletePressed: NotificationService.clearHistory()

        MouseArea {
            anchors.fill: parent
            onClicked: root.visible = false
        }

        Rectangle {
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: {
                HyprlandService.fullscreenWindow;
                const isFullscreen = HyprlandService.isScreenFullscreen(root.screen);
                if (!BarState.visible || isFullscreen) {
                    Bar.topMargin;
                } else if (BarState.visible) {
                    Bar.topMargin + Bar.barHeight * 1.1;
                }
            }
            anchors.rightMargin: Bar.rightMargin
            implicitWidth: Notifications.notificationWidth
            implicitHeight: Math.min(root.height / 2, Math.max(105, row.implicitHeight + listView.contentHeight + 20))
            radius: Appearance.radius
            color: Colors.bg

            MouseArea {
                anchors.fill: parent
            }

            ColumnLayout {
                id: column
                anchors.fill: parent
                anchors.margins: Bar.barPadding
                spacing: Bar.widgetSpacing

                RowLayout {
                    id: row
                    Layout.fillWidth: true
                    Text {
                        text: "Notifications"
                        color: Colors.accent
                        font.family: Appearance.font
                        font.pixelSize: Appearance.fontSize + 2
                        font.bold: true
                        Layout.fillWidth: true
                    }
                    Text {
                        visible: NotificationService.history.length > 0
                        text: "Clear all"
                        color: Colors.fg
                        font.family: Appearance.font
                        font.pixelSize: Appearance.fontSize

                        MouseArea {
                            anchors.fill: parent
                            anchors.margins: -4
                            onClicked: NotificationService.clearHistory()
                        }
                    }
                }
                ListView {
                    id: listView
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    clip: true
                    spacing: Bar.widgetSpacing
                    model: NotificationService.history

                    delegate: NotificationCard {
                        width: ListView.view.width
                        isHistory: true
                        onRemoveRequested: NotificationService.removeHistoryItem(modelData.id)
                    }
                    Text {
                        anchors.centerIn: parent
                        visible: NotificationService.history.length === 0
                        text: "No notifications"
                        color: Colors.fg
                        font.family: Appearance.font
                        font.pixelSize: Appearance.fontSize
                    }
                }
            }
        }
    }

    IpcHandler {
        target: "notifications"
        function toggle() {
            root.visible = !root.visible;
        }
        function clear() {
            NotificationService.clearHistory();
        }
    }
}
