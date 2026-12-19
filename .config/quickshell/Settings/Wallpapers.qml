pragma Singleton
import QtQuick

QtObject {
    readonly property string dirPath: "/Pictures/wallpapers/"
    readonly property int thumbnailWidth: 192
    readonly property int thumbnailHeight: 108
    readonly property int gridSpacingHeight: 4
    readonly property int gridSpacingWidth: 4
    readonly property int maxGridHeight: 1024
    readonly property int thumbnailColumns: 3
}
