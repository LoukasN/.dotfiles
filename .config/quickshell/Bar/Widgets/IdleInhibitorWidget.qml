import QtQuick
import "../../Services/"
import "../../Settings/"

Item {
    id: root
    implicitWidth: Bar.buttonWidth
    implicitHeight: Bar.barHeight

    property bool active: false
    signal toggled

    Text {
        anchors.centerIn: parent
        text: root.active ? "" : ""
        color: Colors.fg
        font.family: Appearance.font
        font.pixelSize: Appearance.fontSize
        font.weight: Font.Bold
    }

    MouseArea {
        cursorShape: Qt.PointingHandCursor
        anchors.fill: parent
        onClicked: root.toggled()
    }
}
