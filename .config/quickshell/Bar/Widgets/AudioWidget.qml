import QtQuick
import Quickshell
import Quickshell.Io
import "../../Common/"
import "../../Services/"
import "../../Settings/"

Row {
    id: root
    required property PanelWindow parentWindow

    Text {
        id: output
        text: AudioService.outputIcon + " " + AudioService.outputVolume + "%"
        color: AudioService.outputMuted ? Colors.warning : Colors.fg
        font.family: Appearance.font
        font.pixelSize: Appearance.fontSize
        font.weight: Font.Bold
        property real scrollAccum: 0

        MouseArea {
            z: 1
            cursorShape: Qt.PointingHandCursor
            anchors.fill: parent
            acceptedButtons: Qt.RightButton | Qt.MiddleButton
            onWheel: wheel => {
                output.scrollAccum += wheel.angleDelta.y;
                if (Math.abs(output.scrollAccum) >= 120) {
                    const delta = wheel.angleDelta.y > 0 ? 0.01 : -0.01;
                    const newVolume = Math.max(0, Math.min(1.5, AudioService.outputVolume / 100 + delta));
                    AudioService.setVolume(newVolume);
                    output.scrollAccum = 0;
                }
            }
            onClicked: mouse => {
                if (mouse.button === Qt.RightButton) {
                    if (!pavuProc.running)
                        pavuProc.running = true;
                } else if (mouse.button === Qt.MiddleButton){
                    AudioService.toggleOutputMute();
                }
            }
        }

        InfoPopup {
            anchors.fill: parent
            parentWindow: root.parentWindow
            text: AudioService.sinkName
            enabled: true
        }
    }
    Text {
        id: input
        text: " " + (AudioService.inputMuted ? "" : "")
        color: AudioService.inputMuted ? Colors.warning : Colors.fg
        font.family: Appearance.font
        font.pixelSize: Appearance.fontSize
        font.weight: Font.Bold

        MouseArea {
            z: 1
            cursorShape: Qt.PointingHandCursor
            anchors.fill: parent
            acceptedButtons: Qt.RightButton | Qt.MiddleButton
            onClicked: mouse => {
                if (mouse.button === Qt.RightButton) {
                    if (!pavuInputProc.running)
                        pavuInputProc.running = true;
                } else if (mouse.button === Qt.MiddleButton){
                    AudioService.toggleInputMute();
                }
            }
        }

        InfoPopup {
            anchors.fill: parent
            parentWindow: root.parentWindow
            text: AudioService.sourceName
            enabled: true
        }
    }

    Process {
        id: pavuProc
        command: ["pavucontrol", "-t", "3"]
    }

    Process {
        id: pavuInputProc
        command: ["pavucontrol", "-t", "4"]
    }
}
