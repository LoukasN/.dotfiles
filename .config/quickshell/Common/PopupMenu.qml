import Quickshell
import Quickshell.Wayland
import QtQuick
import "../Services/"
import "../Settings/"

PanelWindow {
    id: root
    property bool centered: false
    required property ShellScreen screen
    visible: false
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    default property alias content: contentItem.data
    function close() {
        root.visible = false;
    }
    function toggle() {
        root.visible = !root.visible;
    }

    anchors {
        top: true
        left: true
        right: true
        bottom: true
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.close()
    }

    Rectangle {
        anchors.centerIn: root.centered ? parent : undefined
        anchors.top: root.centered ? undefined : parent.top
        anchors.right: root.centered ? undefined : parent.right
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
        implicitWidth: contentItem.implicitWidth + Menus.menuButtonSpacingWidth
        implicitHeight: contentItem.implicitHeight + Menus.menuButtonSpacingHeight
        radius: Appearance.radius
        color: Colors.bg

        MouseArea {
            anchors.fill: parent
        }

        Item {
            id: contentItem
            anchors.centerIn: parent
            implicitWidth: {
                let width = 0;
                for (const child of children)
                    width = Math.max(width, child.implicitWidth);
                return width;
            }
            implicitHeight: {
                let height = 0;
                for (const child of children)
                    height = Math.max(height, child.implicitHeight);
                return height;
            }
        }
    }
}
