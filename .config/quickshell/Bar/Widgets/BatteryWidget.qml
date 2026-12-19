import QtQuick
import Quickshell
import "../../Services/"
import "../../Settings/"
import "../../Common/"

Item {
    id: root
    implicitWidth: batteryText.implicitWidth
    implicitHeight: batteryText.implicitHeight

    required property PanelWindow parentWindow

    Text {
        id: batteryText
        text: (BatteryService.isPluggedIn ? " " : "") + BatteryService.icon + "" + BatteryService.capacity + "%"
        color: BatteryService.isCritical ? Colors.critical : BatteryService.isWarning ? Colors.warning : BatteryService.isPaused ? Colors.threshold : Colors.fg
        font.family: Appearance.font
        font.pixelSize: Appearance.fontSize
        font.weight: Font.Bold
    }

    InfoPopup {
        id: batteryPopup
        anchors.fill: parent
        parentWindow: root.parentWindow
        text: BatteryService.info
    }
}
