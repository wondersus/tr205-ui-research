import QtQuick 2.9
import QtQuick.Layouts 1.1

import "../styles"

Item {
    id: control
    width: parent ? AppTheme.currentTheme.var_list_cell_width : 0
    height: AppTheme.currentTheme.var_list_cell_height
    anchors.horizontalCenter: parent.horizontalCenter
    scale: mouseArea.pressed ? AppTheme.currentTheme.var_scale_size : 1.0
    opacity: mouseArea.pressed ? 0.4 : 1.0

    default property alias content: pData.data

    signal clicked

    Rectangle {
        anchors.fill: parent
        color: AppTheme.currentTheme.color_elevation_bg_low
        radius: 8
    }

    FocusScope {
        id: pData
        anchors.fill: parent
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            control.clicked()
        }
    }
}
