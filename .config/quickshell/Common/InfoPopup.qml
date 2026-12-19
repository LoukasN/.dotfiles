import QtQuick
import Quickshell
import "../Settings"

Item {
    id: root

    required property PanelWindow parentWindow
    required property string text
    property alias hovered: mouseArea.containsMouse

    MouseArea {
        id: mouseArea
        width: root.width
        height: root.height
        hoverEnabled: true
        onPositionChanged: {
            const pos = root.mapToItem(null, 0, 0);
            popup.anchor.rect = Qt.rect(pos.x, pos.y + Bar.barHeight / 2.8, root.width, root.height);
            popup.visible = true;
        }
        onExited: {
            popup.visible = false;
        }
    }

    PopupWindow {
        id: popup
        visible: false
        anchor {
            window: root.parentWindow
            edges: Edges.Bottom
            gravity: Edges.Bottom
        }
        implicitWidth: text.width + 16
        implicitHeight: text.height + 10
        color: Colors.bg

        Text {
            id: text
            anchors.centerIn: parent
            text: root.text
            color: Colors.fg
            font.family: Appearance.font
            font.pixelSize: Appearance.fontSize
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
    }
}
