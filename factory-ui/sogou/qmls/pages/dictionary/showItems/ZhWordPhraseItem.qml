import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: wordPhraseItem
    width: parent.width
    property alias value: valueText.text
    clip: true

    height: value == "" ? 0 : (titleText.height + valueText.height + 12 + 20 + 17)

    Text {
        id: titleText
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.top: parent.top
        anchors.topMargin: 22

        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        wrapMode: Text.Wrap
        text: qsTr("组词：")
    }

    Text {
        id: valueText
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.right: parent.right
        anchors.rightMargin: 12
        anchors.top: titleText.bottom
        anchors.topMargin: 5
        wrapMode: Text.Wrap
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
    }
}
