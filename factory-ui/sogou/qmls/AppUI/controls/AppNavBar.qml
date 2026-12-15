import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

Item {
    id: control
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.top: parent.top
    height: AppTheme.currentTheme.var_navbar_height

    property alias leftBarItem: leftItem.sourceComponent
    property alias titleItem: titleItem.sourceComponent
    property alias rightBarItem: rightItem.sourceComponent

    property alias backgroundColor: bg.color
    property color titleColor: AppTheme.currentTheme.color_white

    property real contentWidth: AppTheme.currentTheme.var_navbar_height
    property string title

    signal backClicked()

    Rectangle {
        id: bg
        anchors.fill: parent
        color: AppTheme.currentTheme.color_transparent
    }

    Loader {
        id: leftItem
        anchors.left: parent.left
        sourceComponent: Item {
            width: contentWidth
            height: AppTheme.currentTheme.var_navbar_height
            AppIcon {
                anchors.left: parent.left
                anchors.leftMargin: 1
                source: mouseArea.containsMouse ? AppTheme.currentTheme.icon_back_pressed : AppTheme.currentTheme.icon_back
                sourceSize: AppTheme.currentTheme.size_icon_back
            }

            AppMouseArea {
                id: mouseArea
                anchors.fill: parent
                onDelayTriggered: backClicked()
            }
        }
    }

    Loader {
        id: titleItem
        anchors.horizontalCenter: parent.horizontalCenter
        sourceComponent: AppText {
            anchors.centerIn: parent
            text: title
            font.pixelSize: 20
            color: titleColor
        }
    }

    Loader {
        id: rightItem
        anchors.right: parent.right
    }
}
