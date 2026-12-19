pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import "../Services/"
import "../Settings/"
import "./Widgets/"

Scope {
    id: scope
    required property var networkMenu
    required property var bluetoothMenu

    IpcHandler {
        target: "bar"
        function toggle() {
            BarState.visible = !BarState.visible;
        }
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: panelWindow
            required property var modelData
            screen: modelData

            property bool ready: false
            visible: ready && BarState.visible

            Timer {
                interval: 100
                running: true
                onTriggered: panelWindow.ready = true
            }

            anchors {
                top: true
                left: true
                right: true
            }

            margins {
                top: Bar.topMargin
                left: Bar.leftMargin
                right: Bar.rightMargin
            }

            implicitHeight: Bar.barHeight
            color: Colors.barBg

            RowLayout {
                anchors.fill: parent

                Rectangle {
                    implicitHeight: Bar.barHeight
                    implicitWidth: leftRow.implicitWidth + Bar.barPadding
                    color: Colors.bg
                    radius: Appearance.radius

                    RowLayout {
                        id: leftRow
                        anchors.centerIn: parent

                        WorskpacesWidget {
                            screen: panelWindow.modelData
                        }

                        WindowTitleWidget {
                            id: windowTitle
                            Layout.leftMargin: windowTitle.text === "" ? 0 : 8
                            Layout.rightMargin: windowTitle.text === "" ? 0 : 8
                            Layout.maximumWidth: Bar.maxTitleWidth
                        }
                    }
                }

                Item {
                    Layout.fillWidth: true
                }

                Rectangle {
                    color: Colors.bg
                    radius: Appearance.radius
                    implicitHeight: Bar.barHeight
                    implicitWidth: rightRow.implicitWidth + Bar.barPadding * 2

                    RowLayout {
                        id: rightRow
                        anchors.centerIn: parent
                        spacing: Bar.widgetSpacing

                        BacklightWidget {
                            visible: BacklightService.hasBacklight
                        }

                        DividerWidget {
                            visible: BacklightService.hasBacklight
                        }

                        AudioWidget {
                            parentWindow: panelWindow
                        }

                        DividerWidget {}

                        NetworkWidget {
                            parentWindow: panelWindow
                            networkMenu: scope.networkMenu
                        }

                        DividerWidget {
                            visible: BluetoothService.adapterExists
                        }

                        BluetoothWidget {
                            visible: BluetoothService.adapterExists
                            parentWindow: panelWindow
                            bluetoothMenu: scope.bluetoothMenu
                        }

                        DividerWidget {}

                        BatteryWidget {
                            parentWindow: panelWindow
                        }

                        DividerWidget {}

                        ClockWidget {
                            parentWindow: panelWindow
                        }

                        DividerWidget {}

                        LanguageWidget {}

                        DividerWidget {}

                        IdleInhibitor {
                            id: idleInhibitor
                            enabled: BarState.idleInhibited
                            window: panelWindow
                        }

                        IdleInhibitorWidget {
                            id: inhibitorWidget
                            active: BarState.idleInhibited
                            onToggled: {
                                BarState.idleInhibited = !BarState.idleInhibited;
                            }
                        }

                        DividerWidget {
                            visible: trayWidget.count > 0
                        }

                        SystemTrayWidget {
                            id: trayWidget
                            parentWindow: panelWindow
                        }
                    }
                }
            }
        }
    }
}
