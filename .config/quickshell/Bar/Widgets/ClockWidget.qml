import QtQuick
import Quickshell
import "../../Common/"
import "../../Services/"
import "../../Settings/"

Item {
    id: root
    implicitWidth: timeText.width
    implicitHeight: timeText.height

    required property PanelWindow parentWindow

    Text {
        id: timeText
        text: TimeService.time
        color: Colors.fg
        font.family: Appearance.font
        font.pixelSize: Appearance.fontSize
        font.weight: Font.Bold
    }

    InfoPopup {
        anchors.fill: parent
        parentWindow: root.parentWindow
        text: TimeService.date
    }
}
