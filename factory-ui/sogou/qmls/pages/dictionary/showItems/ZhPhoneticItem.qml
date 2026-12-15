import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: phoneticItem
    height: 24

    property string phonetic: ""
    property string words: ""
    property alias isAutoPlay: playBtn.isAutoPlay

    PlayBtn {
        id: playBtn
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        playContent: words
        isEnTTSLang: false
    }

    Text {
        anchors.left: playBtn.right
        anchors.leftMargin: 4
        anchors.verticalCenter: parent.verticalCenter
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        text: phonetic
        font.family: "Gilroy Bold"
    }
}
