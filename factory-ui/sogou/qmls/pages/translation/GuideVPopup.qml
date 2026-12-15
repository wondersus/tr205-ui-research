import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../translator"

AppVDrawer {
    id: control

    property alias textTarget: txtTargetLang.text

    Rectangle {
        id: rectUpKey
        anchors.top: parent.top
        anchors.topMargin: 80
        anchors.right: parent.right
        anchors.rightMargin: 4
        width: 4
        height: 44
        radius: 2
        color: AppTheme.currentTheme.color_cyan_primary
    }

    AppText {
        id: txtUpKeyTips
        anchors.top: parent.top
        anchors.topMargin: 75
        anchors.right: rectUpKey.left
        anchors.rightMargin: 8
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: PenTr.trans_up_key_tip
        horizontalAlignment: Text.AlignRight
    }

    AppText {
        id: txtTargetLang
        anchors.top: parent.top
        anchors.topMargin: 100
        anchors.right: rectUpKey.left
        anchors.rightMargin: 8
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.weight: Font.DemiBold
        maximumLineCount: 1
        width: 138
        elide: Text.ElideRight
        horizontalAlignment: Text.AlignRight
    }

    Rectangle {
        id: rectDownKey
        anchors.top: parent.top
        anchors.topMargin: 172
        anchors.right: parent.right
        anchors.rightMargin: 4
        width: 4
        height: 44
        radius: 2
        color: AppTheme.currentTheme.color_red_primary
    }

    AppText {
        id: txtDownKeyTips
        anchors.top: parent.top
        anchors.topMargin: 165
        anchors.right: rectUpKey.left
        anchors.rightMargin: 8
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: PenTr.trans_down_key_tip
        horizontalAlignment: Text.AlignRight
    }

    AppText {
        id: txtSourceLang
        anchors.top: parent.top
        anchors.topMargin: 190
        anchors.right: rectUpKey.left
        anchors.rightMargin: 8
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.weight: Font.DemiBold
        text: PenTr.speak_chinese
        horizontalAlignment: Text.AlignRight
    }

    AppButton {
        id: btnConfirm
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        width: 146
        height: 48
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        round: true
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_middle
        textColor: AppTheme.currentTheme.color_gray_contrast_strongest_light
        text: PenTr.got_it

        onClicked: {
            control.close()
        }
    }
}
