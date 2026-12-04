pragma ComponentBehavior: Bound

import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "../Common/"
import "../Services/"

PopupMenu {
    id: menu
    centered: true

    function activate(i) {
        const entry = ClipboardService.entries[i];
        if (entry === undefined)
            return;
        menu.close();
        ClipboardService.copyEntry(entry);
    }

    onVisibleChanged: if (visible) {
        ClipboardService.refresh();
        list.currentIndex = 0;
        list.forceActiveFocus();
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: Theme.menuButtonGap

        RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: Theme.leftMargin
            Layout.rightMargin: Theme.rightMargin

            Text {
                text: "Clipboard"
                color: Theme.fg
                font.family: Theme.font
                font.pixelSize: Theme.fontSize + 4
                font.bold: true
            }

            Item {
                Layout.fillWidth: true
            }

            Text {
                text: ClipboardService.entries.length + (ClipboardService.entries.length === 1 ? " item" : " items")
                color: Theme.fg
                opacity: 0.6
                font.family: Theme.font
                font.pixelSize: Theme.fontSize
            }
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 1
            color: Theme.fg
            opacity: 0.15
        }

        ListView {
            id: list
            focus: true
            clip: true
            implicitWidth: Theme.displayWidth / 2
            implicitHeight: Math.min(contentHeight, Theme.displayHeight / 2)
            spacing: Theme.menuButtonGap
            model: ClipboardService.entries
            keyNavigationWraps: true
            highlightMoveDuration: 0

            Keys.onEscapePressed: menu.close()
            Keys.onReturnPressed: menu.activate(currentIndex)
            Keys.onEnterPressed: menu.activate(currentIndex)
            Keys.onDeletePressed: event => {
                if (event.modifiers & Qt.ShiftModifier) {
                    ClipboardService.deleteAllEntries();
                } else {
                    const entry = ClipboardService.entries[currentIndex];
                    if (entry !== undefined)
                        ClipboardService.deleteEntry(entry);
                }
            }

            delegate: Rectangle {
                id: button
                required property int index
                required property string modelData

                width: ListView.view.width
                height: label.implicitHeight + label.font.pixelSize * Theme.menuButtonSpacingHeight / 16
                radius: Theme.radius
                color: ListView.isCurrentItem ? Theme.hovered : Theme.bg

                Text {
                    id: label
                    anchors.fill: parent
                    anchors.leftMargin: font.pixelSize * Theme.menuButtonSpacingWidth / 32
                    anchors.rightMargin: anchors.leftMargin
                    verticalAlignment: Text.AlignVCenter
                    text: ClipboardService.label(button.modelData)
                    color: Theme.fg
                    font.family: Theme.font
                    font.pixelSize: Theme.fontSize + 4
                    elide: Text.ElideRight
                    maximumLineCount: 1
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onPositionChanged: list.currentIndex = button.index
                    onClicked: menu.activate(button.index)
                }
            }
        }
    }

    IpcHandler {
        target: "clipboardMenu"
        function toggle() {
            menu.toggle();
        }
    }
}
