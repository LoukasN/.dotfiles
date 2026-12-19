import QtQuick
import "../../Settings/"

Text {
    text: "│"
    color: Colors.fg
    font.family: Appearance.font
    font.pixelSize: Appearance.fontSize * 0.8
    font.weight: Font.Bold
    opacity: 0.6
    leftPadding: Bar.dividerSidesPadding
    rightPadding: Bar.dividerSidesPadding
}
