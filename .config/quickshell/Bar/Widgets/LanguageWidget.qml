import QtQuick
import "../../Services/"
import "../../Settings/"

Text {
    text: (HyprlandService.keyboardLayouts[HyprlandService.layoutIndex] ?? "").toUpperCase()
    color: Colors.fg
    font.family: Appearance.font
    font.pixelSize: Appearance.fontSize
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
