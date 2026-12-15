import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"
import "../components"
import "../settings"
import "../translator"

Item {
    id: control
    width: AppTheme.currentTheme.var_screen_width
    height: rectContent.height + 32

    property alias model: listView.model
    property alias currentIndex: listView.currentIndex

    signal selected(int index)

    Rectangle {
        id: rectContent
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        width: AppTheme.currentTheme.var_list_cell_width
        color: AppTheme.currentTheme.color_elevation_bg_low
        height: listView.count > 0 ? (AppTheme.currentTheme.var_list_cell_height
                                      * listView.count + listView.count - 1) : 0
        radius: 8

        AppSelectorListView {
            id: listView
            anchors.fill: parent
            interactive: false
            spacing: 1
            onSelected: control.selected(index)
        }

        Column {
            anchors.fill: parent

            Repeater {
                model: listView.count > 0 ? listView.count - 1 : []
                delegate: Item {
                    width: parent.width
                    height: AppTheme.currentTheme.var_list_cell_height + 1

                    AppHLine {
                        anchors.bottom: parent.bottom
                        color: AppTheme.currentTheme.color_elevation_bg_middle
                    }
                }
            }
        }
    }
}
