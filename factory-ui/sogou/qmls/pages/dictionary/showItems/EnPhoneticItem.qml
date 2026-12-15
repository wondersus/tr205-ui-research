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
    }

    AppRollingText {
        anchors.left: playBtn.right
        anchors.leftMargin: 4
        anchors.right: parent.right
        anchors.rightMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.pixelSize: AppTheme.currentTheme.font_size_en_18
        text: phonetic == "" ? "" : PenTr.usa_phonetic + "/" + phonetic + "/"
        font.family: "Gilroy Bold"
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignVCenter
    }
}
