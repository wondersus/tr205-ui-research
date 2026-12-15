import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: aboutUsPage
    title: PenTr.about_us
    flickable.contentHeight: columnList.implicitHeight + 80

    property int clickVerCnt: 0
    property int clickSnCnt: 0

    ListModel {
        id: listModel
    }

    function initModel() {
        listModel.append({
                             "name": PenTr.product_type,
                             "value": "TR205"
                         })
        listModel.append({
                             "name": PenTr.system_version,
                             "value": globalManager.osName + " " + globalManager.systemVersion
                         })
        listModel.append({
                             "name": PenTr.storage,
                             "value": Math.round(
                                          (8 - globalManager.totalDiskSize
                                           + globalManager.usedDiskSize) * 10) / 10 + "G/" + "8G"
                         })
        listModel.append({
                             "name": PenTr.sn,
                             "value": globalManager.sn
                         })
        listModel.append({
                             "name": PenTr.wlan_address,
                             "value": configManager.wlanAddress
                         })
        listModel.append({
                             "name": PenTr.bluetooth_address,
                             "value": configManager.btAddress
                         })
    }

    Component.onCompleted: {
        initModel()
        devManager.detectStorge()
    }

    Column {
        id: columnList
        width: parent.width

        Repeater {
            width: parent.width
            model: listModel
            delegate: Item {
                width: parent.width
                height: 77
                AppText {
                    anchors.top: parent.top
                    anchors.topMargin: 13
                    anchors.left: parent.left
                    anchors.leftMargin: 12
                    font.weight: Font.DemiBold
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_20
                    horizontalAlignment: Text.AlignLeft
                    text: name
                }

                AppText {
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 13
                    anchors.left: parent.left
                    anchors.leftMargin: 12
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                    horizontalAlignment: Text.AlignLeft
                    color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                    text: value
                }

                AppHLine {
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: 12
                }

                MouseArea {
                    anchors.fill: parent
                    enabled: index === 1 || index === 3
                    onClicked: {
                        if (index === 1) {
                            clickVerCnt++
                        } else {
                            clickSnCnt++
                        }

                        if (clickVerCnt > 5 && clickSnCnt > 5) {
                            PenSettings.pageStack.pushOtherPage(
                                        PenSettings.page_debug_hide)
                            clickVerCnt = 0
                            clickSnCnt = 0
                        }
                    }
                }
            }
        }
    }

    ButtonSecondary {
        width: 316
        height: 56
        radius: 8
        round: false
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        text: PenTr.go_reset
        font.weight: Font.DemiBold
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_low
        textColor: AppTheme.currentTheme.color_gray_contrast_strongest_light
        horizontalAlignment: Text.AlignLeft

        onClicked: {
            confirm.open()
        }
    }

    ConfirmPopup {
        id: confirm
        btnText: PenTr.go_continue
        btnColor: AppTheme.currentTheme.color_base_bg_primary
        btnBgColor: AppTheme.currentTheme.color_red_primary
        contentText: PenTr.reset_and_clear_data

        onClicked: {
            devManager.triggerFactoryReset()
            globalManager.showGlobalPopup(false, PenTr.shutting_down)
        }
    }
}
