import Quickshell.Services.Notifications as QsNotifications
import QtQuick
import QtQuick.Layouts

import "../Settings/"

Rectangle {
    id: card
    required property var modelData
    property bool isHistory: false
    signal removeRequested
    Layout.fillWidth: true
    implicitHeight: layout.implicitHeight + Bar.barPadding * 2
    color: Colors.bg
    border.color: modelData.urgency === QsNotifications.NotificationUrgency.Critical ? Colors.critical : Colors.accent
    radius: Appearance.radius

    MouseArea {
        anchors.fill: parent
        onClicked: {
            if (card.isHistory) {
                card.removeRequested();
                return;
            }
            const defaultAction = card.modelData.actions.find(action => action.identifier === "default");
            if (defaultAction) {
                defaultAction.invoke();
            } else {
                card.modelData.dismiss();
            }
        }
    }

    Timer {
        running: !card.isHistory && card.modelData.urgency !== QsNotifications.NotificationUrgency.Critical
        interval: {
            const timeout = card.modelData.expireTimeout;
            if (timeout > 0)
                card.modelData.expireTimeout;
            else
                Notifications.defaultNotificationTimeout;
        }
        onTriggered: card.modelData.dismiss()
    }

    Timer {
        running: !card.isHistory && card.modelData.urgency === QsNotifications.NotificationUrgency.Critical
        interval: {
            const timeout = card.modelData.expireTimeout;
            if (timeout > 0)
                card.modelData.expireTimeout;
            else
                Notifications.defaultNotificationTimeoutUrgent;
        }
        onTriggered: card.modelData.dismiss()
    }

    RowLayout {
        id: layout
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: Bar.barPadding
        spacing: Bar.widgetSpacing

        Image {
            Layout.preferredHeight: Notifications.notificationIconSize
            Layout.preferredWidth: Notifications.notificationIconSize
            Layout.alignment: Qt.AlignHCenter
            fillMode: Image.PreserveAspectFit
            visible: source.toString() !== ""
            source: card.modelData.image || card.modelData.appicon || ""
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Bar.widgetSpacing
            Text {
                Layout.fillWidth: true
                text: card.modelData.summary
                color: Colors.accent
                font.family: Appearance.font
                font.pixelSize: Appearance.fontSize + 1
                font.bold: true
                elide: Text.ElideRight
            }

            Text {
                Layout.fillWidth: true
                visible: text !== ""
                text: card.modelData.body
                color: Colors.fg
                font.family: Appearance.font
                font.pixelSize: Appearance.fontSize
                wrapMode: Text.WordWrap
            }
        }
    }
}
