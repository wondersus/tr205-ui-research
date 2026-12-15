import QtQuick 2.0

import "../AppUI"
import "../translator"

Flickable {
    id: control
    width: AppTheme.currentTheme.var_list_cell_width
    height: AppTheme.currentTheme.var_list_cell_height
    contentWidth: AppTheme.currentTheme.var_list_cell_width + slideWidth // 这里加116是给侧滑区域空间
    contentHeight: height
    boundsBehavior: Flickable.StopAtBounds // 设置边界不会被拉出

    default property alias content: pData.data
    property Component slideItem: null

    property int slideWidth: 116

    signal selected(int index)
    signal removed(int index)

    Behavior on contentX {
        NumberAnimation {
            duration: 120
        }
    }

    onFlickEnded: {
        if (contentX > slideWidth / 5) {
            contentX = slideWidth
        } else {
            contentX = 0
        }
    }

    onMovementEnded: {
        if (contentX > slideWidth / 5) {
            contentX = slideWidth
        } else {
            contentX = 0
        }
    }

    Item {
        anchors.fill: parent
        width: parent.width
        height: parent.height

        Rectangle {
            width: AppTheme.currentTheme.var_list_cell_width
            height: parent.height
            color: AppTheme.currentTheme.color_elevation_bg_low
            opacity: mouseArea.pressed ? 0.4 : 1.0
            radius: 8

            FocusScope {
                id: pData
                anchors.fill: parent
            }

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: control.selected(index)
            }
        }

        // 侧滑区域
        Item {
            anchors.right: parent.right
            height: parent.height
            width: slideWidth // 这里与上面的contentWidth后加的数值对应

            Loader {
                anchors.fill: parent
                sourceComponent: slideItem
            }
        }
    }

    slideItem: DeleteButton {
        anchors.left: parent.left
        anchors.leftMargin: 4
        anchors.right: parent.right
        width: parent.width
        height: parent.height
        text: PenTr.delete_one

        onClicked: {
            control.removed(index)
        }
    }
}
