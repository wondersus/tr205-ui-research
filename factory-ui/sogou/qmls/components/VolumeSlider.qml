import QtQuick 2.9

import "../AppUI"

AppDrawer {
    height: 15
    modal: false
    edge: Qt.BottomEdge

    background: Rectangle {
        anchors.fill: parent
        color: AppTheme.currentTheme.color_transparent
    }

    function resetTimer() {
        if (!visible) {
            return
        }

        if (timer.running) {
            timer.restart()
        } else {
            timer.start()
        }
    }

    Rectangle {
        id: back
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 4
        width: 140
        height: 8
        radius: height / 2
        color: AppTheme.currentTheme.color_elevation_bg_high

        Rectangle {
            id: front
            width: configManager.volume / 5 * parent.width
            height: parent.height
            radius: back.radius
            color: AppTheme.currentTheme.color_cyan_primary

            Rectangle {
                id: rightRect
                visible: front.width < back.width - parent.radius
                         && front.width > parent.radius
                anchors.right: parent.right
                width: parent.radius
                height: parent.height
                color: AppTheme.currentTheme.color_cyan_primary
            }
        }

        Timer {
            id: timer
            interval: 2000
            repeat: false

            onTriggered: {
                close()
            }
        }
    }
}
