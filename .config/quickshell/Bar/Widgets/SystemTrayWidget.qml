pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import "../../Services/"
import "../../Settings/"

Row {
    id: systemTray
    spacing: Bar.systemTraySpacing

    required property var parentWindow
    readonly property alias count: trayRepeater.count

    Repeater {
        id: trayRepeater
        model: SystemTray.items
        delegate: Rectangle {
            id: trayDelegate
            required property var modelData
            implicitHeight: Bar.barHeight
            implicitWidth: Bar.buttonWidth
            color: Colors.barBg
            radius: Appearance.radius

            Image {
                anchors.centerIn: parent
                sourceSize.width: Appearance.fontSize
                sourceSize.height: Appearance.fontSize
                smooth: true
                mipmap: true
                source: trayDelegate.modelData.icon
            }

            QsMenuAnchor {
                id: menuAnchor
                menu: trayDelegate.modelData.menu
                anchor.window: systemTray.parentWindow
            }

            MouseArea {
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton

                onClicked: mouse => {
                    if (mouse.button === Qt.RightButton) {
                        if (trayDelegate.modelData.hasMenu) {
                            const pos = trayDelegate.mapToItem(null, 0, 0);
                            menuAnchor.anchor.rect = Qt.rect(pos.x, pos.y + Bar.barHeight * 1.1, trayDelegate.width, trayDelegate.height);
                            menuAnchor.open();
                        } else
                            trayDelegate.modelData.secondaryActivate();
                    } else {
                        trayDelegate.modelData.activate();
                    }
                }
            }
        }
    }
}
