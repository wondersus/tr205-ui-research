import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"
import "../components"
import "../translator"

AppPopup {
    id: control
    property alias leftBtnText: btnLeft.text
    property alias leftBtnColor: btnLeft.textColor
    property alias leftBtnBgColor: btnLeft.backgroundColor
    property alias leftBtnEnabled: btnLeft.enabled

    property alias rightBtnText: btnRight.text
    property alias rightBtnColor: btnRight.textColor
    property alias rightBtnBgColor: btnRight.backgroundColor
    property alias rightBtnEnabled: btnRight.enabled

    property alias contentText: txtContent.text

    signal canceled
    signal leftBtnClicked
    signal rightBtnClicked

    AppTextButton {
        id: btnCancel
        width: 80
        height: AppTheme.currentTheme.var_title_bar_height
        anchors.top: parent.top
        anchors.left: parent.left
        font.weight: Font.DemiBold
        text: PenTr.cancel
        horizontalAlignment: Text.AlignLeft

        onClicked: {
            control.close()
            control.canceled()
        }
    }

    Row {
        id: rowBtns
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        spacing: 8

        AppButton {
            id: btnLeft
            width: 132
            height: 48
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            round: true
            backgroundColor: AppTheme.currentTheme.color_elevation_bg_middle
            textColor: AppTheme.currentTheme.color_gray_contrast_strongest_light

            onClicked: {
                control.close()
                control.leftBtnClicked()
            }
        }

        AppButton {
            id: btnRight
            width: 132
            height: 48
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            round: true
            backgroundColor: AppTheme.currentTheme.color_elevation_bg_middle
            textColor: AppTheme.currentTheme.color_gray_contrast_strongest_light

            onClicked: {
                control.close()
                control.rightBtnClicked()
            }
        }
    }

    Flickable {
        width: parent.width
        anchors.top: parent.top
        anchors.topMargin: AppTheme.currentTheme.var_title_bar_height
        anchors.bottom: rowBtns.top
        contentHeight: txtContent.textHeight
        clip: true

        AppText {
            id: txtContent
            anchors.centerIn: parent
            width: 272
            wrapMode: Text.Wrap
            elide: Text.ElideRight
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
            font.weight: Font.DemiBold
        }
    }
}
