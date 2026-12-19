pragma Singleton
import QtQuick

QtObject {
    readonly property int notificationWidth: 360
    readonly property int notificationIconSize: 36
    readonly property int defaultNotificationTimeout: 5000
    readonly property int defaultNotificationTimeoutUrgent: 15000
}
