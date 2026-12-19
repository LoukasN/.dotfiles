import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import "../Services/"
import "../Settings/"

Variants {
    id: variantsRoot
    model: Quickshell.screens
    required property var notifications

    PanelWindow {
        id: root
        required property var modelData
        screen: modelData
        color: "transparent"

        WlrLayershell.layer: WlrLayer.Overlay

        anchors {
            top: true
            right: true
        }

        margins {
            top: {
                if (!BarState.visible || BarState.fullscreenWindow) {
                    Bar.topMargin;
                } else if (BarState.visible) {
                    Bar.topMargin + Bar.barHeight * 1.1;
                }
            }
            right: Bar.rightMargin
        }

        implicitWidth: Notifications.notificationWidth
        implicitHeight: Math.max(1, column.implicitHeight)
        exclusionMode: ExclusionMode.Ignore

        ColumnLayout {
            id: column
            width: parent.width
            spacing: Bar.widgetSpacing

            Repeater {
                model: variantsRoot.notifications
                delegate: NotificationCard {
                    isHistory: false
                }
            }
        }
    }
}
