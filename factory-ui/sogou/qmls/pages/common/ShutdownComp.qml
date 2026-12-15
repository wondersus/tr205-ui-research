import QtQuick 2.9

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

Rectangle {
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    color: AppTheme.currentTheme.color_base_bg_primary

    property string shutDownTips: ""

    Row {
        anchors.top: parent.top
        anchors.topMargin: 48
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 24

        Column {
            spacing: 8
            AppIconButtonEx {
                width: 108
                height: 64
                radius: 32
                source: AppTheme.currentTheme.icon_shut_down

                onClicked: {
                    if (recordManager.isRecording()) {
                        recordManager.shunDownStopRecord()
                    } else {
                        devManager.sysPowerOff()
                        PenSettings.globalPopup.loader.sourceComponent = exceptionComp
                        PenSettings.globalPopup.loader.item.isLoading = true
                        PenSettings.globalPopup.loader.item.tips = shutDownTips
                        PenSettings.globalPopup.open()
                    }
                }
            }

            AppText {
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                verticalAlignment: Text.AlignTop
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                text: PenTr.shutdown
            }
        }

        Column {
            spacing: 8
            AppIconButtonEx {
                width: 108
                height: 64
                radius: 32
                source: AppTheme.currentTheme.icon_shut_down_cancle

                onClicked: {
                    if (updateManager.getAlert() === 1) {
                        PenSettings.globalPopup.loader.sourceComponent = forceupdateComp
                        PenSettings.globalPopup.open()
                    } else {
                        PenSettings.globalPopup.loader.sourceComponent = null
                        PenSettings.globalPopup.close()
                    }
                }
            }

            AppText {
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                verticalAlignment: Text.AlignTop
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                text: PenTr.cancel
            }
        }
    }
}
