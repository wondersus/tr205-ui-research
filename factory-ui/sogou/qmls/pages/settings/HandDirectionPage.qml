import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: handDirectionPage
    title: PenTr.hand_direction
    flickable.contentHeight: 164

    Rectangle {
        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        width: AppTheme.currentTheme.var_list_cell_width
        color: AppTheme.currentTheme.color_elevation_bg_low
        height: 113
        radius: 8

        Column {
            anchors.fill: parent

            Rectangle {
                width: parent.width
                height: AppTheme.currentTheme.var_list_cell_height
                color: AppTheme.currentTheme.color_elevation_bg_low
                opacity: rightMouseArea.pressed ? 0.4 : 1.0
                radius: 8

                AppImageBase {
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    source: AppTheme.currentTheme.icon_right_hand_pink
                }

                AppText {
                    anchors.left: parent.left
                    anchors.leftMargin: 50
                    anchors.verticalCenter: parent.verticalCenter
                    text: PenTr.right_hand_hold
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_20
                    font.weight: Font.DemiBold
                    horizontalAlignment: Text.AlignLeft
                }

                AppImageBase {
                    visible: !configManager.isLeftHand
                    anchors.right: parent.right
                    anchors.rightMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    source: AppTheme.currentTheme.icon_select
                }

                MouseArea {
                    id: rightMouseArea
                    anchors.fill: parent
                    onClicked: {
                        configManager.isLeftHand = false
                    }
                }
            }

            AppHLine {
                color: AppTheme.currentTheme.color_elevation_bg_middle
            }

            Rectangle {
                width: parent.width
                height: AppTheme.currentTheme.var_list_cell_height
                color: AppTheme.currentTheme.color_elevation_bg_low
                opacity: leftMouseArea.pressed ? 0.4 : 1.0
                radius: 8

                AppImageBase {
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    source: AppTheme.currentTheme.icon_left_hand_blue
                }

                AppText {
                    anchors.left: parent.left
                    anchors.leftMargin: 50
                    anchors.verticalCenter: parent.verticalCenter
                    text: PenTr.left_hand_hold
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_20
                    font.weight: Font.DemiBold
                    horizontalAlignment: Text.AlignLeft
                }

                AppImageBase {
                    visible: configManager.isLeftHand
                    anchors.right: parent.right
                    anchors.rightMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    source: AppTheme.currentTheme.icon_select
                }

                MouseArea {
                    id: leftMouseArea
                    anchors.fill: parent
                    onClicked: {
                        configManager.isLeftHand = true
                        pingManager.pingClickEvent(
                                    PingDefine.PING_EVENT_SETTINGS_HAND_DIRECTION)
                    }
                }
            }
        }
    }

    AppText {
        anchors.top: parent.top
        anchors.topMargin: 128
        anchors.left: parent.left
        anchors.leftMargin: 12
        text: PenTr.hand_direction_tips
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
    }
}
