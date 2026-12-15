import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: achievementPage
    title: PenTr.settings

    ListModel {
        id: listModel
    }

    Component.onCompleted: {
        listModel.append({
                             "name": PenTr.account,
                             "pageId": PenSettings.page_user_info,
                             "iconSource": AppTheme.currentTheme.icon_account_login_out
                         })
        listModel.append({
                             "name": "WLAN",
                             "pageId": PenSettings.page_wifi_settings,
                             "iconSource": AppTheme.currentTheme.icon_wifi_signal_blue
                         })
        listModel.append({
                             "name": PenTr.bluetooth,
                             "pageId": PenSettings.page_bluetooth_settings,
                             "iconSource": AppTheme.currentTheme.icon_bluetooth_blue
                         })
        listModel.append({
                             "name": PenTr.volume,
                             "pageId": PenSettings.page_volume_settings,
                             "iconSource": AppTheme.currentTheme.icon_volume_filled_blue
                         })
        listModel.append({
                             "name": PenTr.brightness,
                             "pageId": PenSettings.page_brightness_settings,
                             "iconSource": AppTheme.currentTheme.icon_screen_brightness
                         })
        listModel.append({
                             "name": PenTr.auto_voice,
                             "pageId": PenSettings.page_auto_voice,
                             "iconSource": AppTheme.currentTheme.icon_auto_play_audio
                         })
        listModel.append({
                             "name": PenTr.hand_direction,
                             "pageId": PenSettings.page_hand_direction,
                             "iconSource": AppTheme.currentTheme.icon_hand_pen_direction
                         })
        listModel.append({
                             "name": PenTr.fold_line_scan,
                             "pageId": PenSettings.page_fold_line_scan,
                             "iconSource": AppTheme.currentTheme.icon_fold_line_scan
                         })
        listModel.append({
                             "name": PenTr.auto_close_screen,
                             "pageId": PenSettings.page_auto_close_screen,
                             "iconSource": AppTheme.currentTheme.icon_auto_screen_brightness_green
                         })
        listModel.append({
                             "name": PenTr.auto_shut_down,
                             "pageId": PenSettings.page_auto_shut_down,
                             "iconSource": AppTheme.currentTheme.icon_auto_shut_down_green
                         })
        listModel.append({
                             "name": PenTr.upgrade_version,
                             "pageId": PenSettings.page_upgrade_version,
                             "iconSource": AppTheme.currentTheme.icon_upgrade_version
                         })
        listModel.append({
                             "name": PenTr.about_us,
                             "pageId": PenSettings.page_about_us,
                             "iconSource": AppTheme.currentTheme.icon_about_us
                         })
        listModel.append({
                             "name": PenTr.feedback,
                             "pageId": PenSettings.page_feedback,
                             "iconSource": AppTheme.currentTheme.icon_feedback
                         })
    }

    Component.onDestruction: {
        listModel.clear()
    }

    GridView {
        id: gridView
        anchors {
            top: parent.top
            topMargin: 6
            bottom: parent.bottom
            bottomMargin: 2
        }

        width: parent.width
        model: listModel
        clip: true

        cellWidth: 160
        cellHeight: 60

        ScrollIndicator.vertical: ScrollIndicator {}

        delegate: Item {
            width: parent.cellWidth
            height: parent.cellHeight

            Rectangle {
                width: 156
                height: 56
                color: AppTheme.currentTheme.color_elevation_bg_low
                opacity: mouseArea.pressed ? 0.4 : 1.0
                scale: mouseArea.pressed ? AppTheme.currentTheme.var_scale_size : 1.0
                radius: 8

                AppIcon {
                    id: icon
                    anchors.left: parent.left
                    anchors.leftMargin: 20
                    anchors.verticalCenter: parent.verticalCenter
                    source: iconSource
                    sourceSize: Qt.size(24, 24)
                }

                AppText {
                    id: textTitle
                    anchors.left: icon.right
                    anchors.leftMargin: 8
                    anchors.verticalCenter: parent.verticalCenter
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_20
                    font.weight: Font.DemiBold
                    elide: Text.ElideRight
                    horizontalAlignment: Text.AlignLeft
                    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                    text: name
                }

                Rectangle {
                    width: 12
                    height: 12
                    radius: 6
                    anchors.right: parent.right
                    anchors.rightMargin: 6
                    anchors.verticalCenter: parent.verticalCenter
                    color: AppTheme.currentTheme.color_red_primary
                    visible: pageId === PenSettings.page_upgrade_version
                             && !updateManager.isLatestVersion
                }

                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    onClicked: {
                        PenSettings.pageStack.pushSettingsPage(pageId)
                    }
                }
            }
        }
    }

    //    Column {
    //        id: columnList
    //            anchors {
    //                horizontalCenter: parent.horizontalCenter
    //                top: parent.top
    //                topMargin: 18
    //                bottom: parent.bottom
    //                bottomMargin: 16
    //            }
    //            spacing: 4

    //        SimpleRow {
    //            height: 64
    //            iconVisable: true
    //            iconSource: AppTheme.currentTheme.icon_default_avatar
    //            iconSourceSize: Qt.size(28, 28)
    //            title: PenTr.login

    //            onClicked: pushPage(PenSettings.page_user_info)
    //        }

    //        // 占位
    //        AppHPlaceholder {
    //            height: 16
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            statusVisable: true
    //            iconSource: AppTheme.currentTheme.icon_bluetooth_green
    //            title: "WLAN"
    //            statusText: globalManager.netAvailable ? PenTr.connected : PenTr.not_connect

    //            onClicked: pushPage(PenSettings.page_wifi_settings)
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            statusVisable: true
    //            iconSource: AppTheme.currentTheme.icon_bluetooth_green
    //            title: PenTr.bluetooth
    //            statusText: configManager.isBtOn ? PenTr.opened : PenTr.not_open

    //            onClicked: pushPage(PenSettings.page_bluetooth_settings)
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            iconSource: AppTheme.currentTheme.icon_screen_brightness
    //            title: PenTr.brightness

    //            onClicked: pushPage(PenSettings.page_brightness_settings)
    //        }

    //        AppHPlaceholder {
    //            height: 16
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            iconSource: AppTheme.currentTheme.icon_auto_play_audio
    //            title: PenTr.volume

    //            onClicked: pushPage(PenSettings.page_volume_settings)
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            statusVisable: true
    //            iconSource: AppTheme.currentTheme.icon_auto_play_audio
    //            title: PenTr.auto_voice
    //            statusText: configManager.isAutoVoice ? PenTr.opened : PenTr.not_open

    //            onClicked: pushPage(PenSettings.page_auto_voice)
    //        }

    //        AppHPlaceholder {
    //            height: 16
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            statusVisable: true
    //            iconSource: AppTheme.currentTheme.icon_left_hand_blue_middle
    //            title: PenTr.hand_direction
    //            statusText: configManager.isLeftHand ? PenTr.left_hand : PenTr.right_hand

    //            onClicked: pushPage(PenSettings.page_hand_direction)
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            statusVisable: true
    //            iconSource: AppTheme.currentTheme.icon_fold_line_scan
    //            title: PenTr.fold_line_scan
    //            statusText: configManager.isFoldLineScan ? PenTr.opened : PenTr.not_open

    //            onClicked: pushPage(PenSettings.page_fold_line_scan)
    //        }

    //        AppHPlaceholder {
    //            height: 16
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            iconSource: AppTheme.currentTheme.icon_upgrade_version
    //            title: PenTr.upgrade_version

    //            onClicked: pushPage(PenSettings.page_upgrade_version)
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            iconSource: AppTheme.currentTheme.icon_about_us_orange
    //            title: PenTr.about_us

    //            onClicked: pushPage(PenSettings.page_about_us)
    //        }

    //        AppHPlaceholder {
    //            height: 16
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            iconSource: AppTheme.currentTheme.icon_screen_brightness
    //            title: PenTr.theme

    //            onClicked: pushPage(PenSettings.page_theme_settings)
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            iconSource: AppTheme.currentTheme.icon_screen_brightness
    //            title: PenTr.icons

    //            onClicked: pushPage(PenSettings.page_icons_settings)
    //        }

    //        SimpleRow {
    //            iconVisable: true
    //            iconSource: AppTheme.currentTheme.icon_screen_brightness
    //            title: PenTr.photo_album

    //            onClicked: pushPage(PenSettings.page_photo_album)
    //        }
    //    }
}
