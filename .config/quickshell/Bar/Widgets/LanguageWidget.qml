import QtQuick
import "../../Services/"

Text {
    text: (HyprlandService.keyboardLayouts[HyprlandService.layoutIndex] ?? "").toUpperCase()
    color: Theme.fg
    font.family: Theme.font
    font.pixelSize: Theme.fontSize
    font.weight: Font.Bold

    MouseArea {
        cursorShape: Qt.PointingHandCursor
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton
        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                console.log(HyprlandService.keyboardLayout);
            }
        }
    }
}
