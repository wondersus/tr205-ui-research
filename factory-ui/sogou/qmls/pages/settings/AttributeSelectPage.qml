import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: attributeSelectPage
    title: PenTr.settings
    flickable.contentHeight: rectContent.height + 20

    function getCloseScreenIndex() {
        var time = configManager.brightTime
        if (time === -1) {
            listView.currentIndex = 6
        } else if (time === 30) {
            listView.currentIndex = 0
        } else {
            var index = time / 60
            listView.currentIndex = index
        }
    }

    function indexCloseScreenTime() {
        if (listView.currentIndex === 0) {
            configManager.brightTime = 30
        } else if (listView.currentIndex === 6) {
            configManager.brightTime = -1
        } else {
            configManager.brightTime = listView.currentIndex * 60
        }

        devManager.setScrBrightTimeTimerEnabled(true)
    }

    function getShutDownIndex() {
        var hour = configManager.autoPowerOffTime
        if (hour === -1) {
            listView.currentIndex = 6
        } else if (hour === 12) {
            listView.currentIndex = 5
        } else {
            listView.currentIndex = hour - 1
        }
    }

    function indexShutDownTime() {
        if (listView.currentIndex === 6) {
            configManager.autoPowerOffTime = -1
        } else if (listView.currentIndex === 5) {
            configManager.autoPowerOffTime = 12
        } else {
            configManager.autoPowerOffTime = listView.currentIndex + 1
        }
    }

    property int type: -1
    onTypeChanged: {
        switch (type) {
        case PenSettings.select_theme:
            attributeSelectPage.title = PenTr.theme
            listView.model = [PenTr.theme_dark, PenTr.theme_light]
            listView.currentIndex = configManager.currentTheme
            break
        case PenSettings.select_close_screen:
            attributeSelectPage.title = PenTr.auto_close_screen
            listView.model = ["30" + PenTr.second, "1" + PenTr.minute, "2"
                              + PenTr.minute, "3" + PenTr.minute, "4"
                              + PenTr.minute, "5" + PenTr.minute, PenTr.never]
            getCloseScreenIndex()
            break
        case PenSettings.select_shun_down:
            attributeSelectPage.title = PenTr.auto_shut_down
            listView.model = ["1" + PenTr.hour, "2" + PenTr.hour, "3" + PenTr.hour, "4"
                              + PenTr.hour, "5" + PenTr.hour, "12" + PenTr.hour, PenTr.never]
            getShutDownIndex()
            break
        default:
            break
        }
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

            onSelected: {
                listView.currentIndex = index

                switch (type) {
                case PenSettings.select_theme:
                    configManager.currentTheme = index
                    break
                case PenSettings.select_close_screen:
                    indexCloseScreenTime()
                    break
                case PenSettings.select_shun_down:
                    indexShutDownTime()
                    break
                default:
                    break
                }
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
