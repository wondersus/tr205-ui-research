import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: dubbingDifficultyPage
    title: PenTr.dubbing_difficulty
    flickable.contentHeight: 188

    Component.onCompleted: {
        listView.currentIndex = configManager.dubbingDifficulty
    }

    Rectangle {
        id: rectContent
        anchors.top: parent.top
        anchors.topMargin: 8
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
            model: [PenTr.primary_rank, PenTr.middle_rank, PenTr.high_rank]

            onSelected: {
                listView.currentIndex = index
                configManager.dubbingDifficulty = index
            }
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
