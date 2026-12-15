import QtQuick 2.9

import "../../AppUI"
import "../../components"
import "../../translator"
import "../../settings"

Rectangle {
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    color: AppTheme.currentTheme.color_base_bg_primary

    AppText {
        id: txtTips
        width: 272
        anchors.top: parent.top
        anchors.topMargin: 32
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        text: PenTr.force_update_tips
        wrapMode: Text.Wrap
        elide: Text.ElideRight
        maximumLineCount: 2
        font.weight: Font.DemiBold
    }

    AppButton {
        id: btnLeft
        width: 160
        height: 48
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 20
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        round: true
        backgroundColor: AppTheme.currentTheme.color_cyan_secondary
        textColor: AppTheme.currentTheme.color_cyan_primary
        text: PenTr.update

        onClicked: {
            PenSettings.globalPopup.loader.sourceComponent = null
            PenSettings.globalPopup.close()
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_upgrade_version)
            PenSettings.pageStack.currentItem.downloadVersion()
        }
    }
}
