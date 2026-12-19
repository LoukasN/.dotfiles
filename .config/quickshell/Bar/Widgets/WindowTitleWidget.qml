import QtQuick
import "../../Services/"
import "../../Settings/"

Text {
    visible: HyprlandService.activeWindowTitle !== "";
    text: HyprlandService.activeWindowTitle
    color: Colors.fg
    font.family: Appearance.font
    font.pixelSize: Appearance.fontSize
    font.weight: Font.Bold
    elide: Text.ElideRight
    maximumLineCount: 1
}
