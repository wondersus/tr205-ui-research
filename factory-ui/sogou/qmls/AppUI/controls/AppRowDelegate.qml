import QtQuick 2.9
import QtQuick.Layouts 1.1

import "../styles"

Item {
    id: cell
    width: parent ? AppTheme.currentTheme.var_list_cell_width : 0
    height: AppTheme.currentTheme.var_list_cell_height
    anchors.horizontalCenter: parent.horizontalCenter

    default property alias content: pData.data

    signal selected(int index)

    Rectangle {
        anchors.fill: parent
        color: AppTheme.currentTheme.color_elevation_bg_low
        opacity: mouseArea.containsPress ? 0.4 : 1.0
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
            selected(index)
        }
    }
}
