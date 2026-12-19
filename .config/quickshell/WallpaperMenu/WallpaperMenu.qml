import Quickshell.Io
import QtQuick
import QtQuick.Controls
import "../Common/"
import "../Services/"
import "../Settings/"

PopupMenu {
    id: menu

    onVisibleChanged: if (visible) {
        WallpaperService.refreshList();
        focusItem.focusedIndex = 0;
        focusItem.forceActiveFocus();
    }

    Item {
        id: focusItem
        implicitWidth: grid.implicitWidth
        implicitHeight: grid.implicitHeight
        focus: true
        onFocusedIndexChanged: grid.positionViewAtIndex(focusedIndex, GridView.Contain)

        property int focusedIndex: 0
        readonly property int count: WallpaperService.wallpapers.length

        Keys.onEscapePressed: menu.close()
        Keys.onLeftPressed: moveFocus(0, -1)
        Keys.onRightPressed: moveFocus(0, 1)
        Keys.onUpPressed: moveFocus(-1, 0)
        Keys.onDownPressed: moveFocus(1, 0)
        Keys.onReturnPressed: {
            WallpaperService.setWallpaper(WallpaperService.wallpapers[focusedIndex]);
            menu.close();
        }

        function moveFocus(rowPosition, columnPosition) {
            const columnCount = Wallpapers.thumbnailColumns;
            const rowCount = Math.ceil(count / columnCount);
            let row = Math.floor(focusedIndex / columnCount);
            let column = focusedIndex % columnCount;
            row = (row + rowPosition + rowCount) % rowCount;
            column = (column + columnPosition + columnCount) % columnCount;
            let index = row * columnCount + column;
            if (index >= count)
                index = count - 1;
            focusedIndex = index;
        }

        GridView {
            id: grid
            cellWidth: Wallpapers.thumbnailWidth + Wallpapers.gridSpacingWidth
            cellHeight: Wallpapers.thumbnailHeight + Wallpapers.gridSpacingHeight
            implicitWidth: cellWidth * Wallpapers.thumbnailColumns
            implicitHeight: Math.min(cellHeight * Math.ceil(WallpaperService.wallpapers.length / Wallpapers.thumbnailColumns), Wallpapers.maxGridHeight)
            clip: true
            model: WallpaperService.wallpapers
            ScrollBar.vertical: ScrollBar {
                policy: ScrollBar.AsNeeded
            }
            delegate: Item {
                id: cell
                required property var modelData
                required property int index
                width: Wallpapers.thumbnailWidth
                height: Wallpapers.thumbnailHeight

                Image {
                    anchors.fill: parent
                    source: "file://" + WallpaperService.wallpaperDir + modelData
                    fillMode: Image.PreserveAspectCrop
                }

                Rectangle {
                    anchors.fill: parent
                    color: "transparent"
                    border.width: 2
                    border.color: {
                        if (cell.index === focusItem.focusedIndex || mouseArea.containsMouse) {
                            return Colors.accent;
                        } else if (cell.modelData === WallpaperService.current) {
                            return Colors.specialAccent;
                        } else {
                            return "transparent";
                        }
                    }
                }
                MouseArea {
                    id: mouseArea
                    hoverEnabled: true
                    anchors.fill: parent
                    onClicked: {
                        focusItem.focusedIndex = cell.index;
                        WallpaperService.setWallpaper(modelData);
                        menu.close();
                    }
                }
            }
        }
    }

    IpcHandler {
        target: "wallpaperMenu"
        function toggle() {
            if (WallpaperService.wallpapers.length > 0)
                menu.toggle();
        }
    }
}
