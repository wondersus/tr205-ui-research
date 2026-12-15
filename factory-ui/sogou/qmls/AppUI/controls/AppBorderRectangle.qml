import QtQuick 2.9

import "../styles"

Rectangle {
    id: control
    color: AppTheme.currentTheme.color_transparent

    property alias leftTop: leftTopCorner.visible
    property alias leftBottom: leftBottomCorner.visible
    property alias rightTop: rightTopCorner.visible
    property alias rightBottom: rightBottomCorner.visible

    Rectangle {
        id: leftTopCorner
        visible: false
        anchors.left: parent.left
        anchors.top: parent.top
        width: control.radius
        height: control.radius
        color: control.color
        opacity: control.opacity
    }

    Rectangle {
        id: leftBottomCorner
        visible: false
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        width: control.radius
        height: control.radius
        color: control.color
        opacity: control.opacity
    }

    Rectangle {
        id: rightTopCorner
        visible: false
        anchors.right: parent.right
        anchors.top: parent.top
        width: control.radius
        height: control.radius
        color: control.color
        opacity: control.opacity
    }

    Rectangle {
        id: rightBottomCorner
        visible: false
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        width: control.radius
        height: control.radius
        color: control.color
        opacity: control.opacity
    }
}
