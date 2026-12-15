import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: dicInvalidItem
    anchors.fill: parent

    property var dicData: null
    property var contentValue: ""

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: contentText.height + descText.height + 16 + 16
        clip: true

        Text {
            id: contentText
            anchors.top: parent.top
            anchors.topMargin: 16
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.rightMargin: 12
            wrapMode: Text.WordWrap
            font.pixelSize: AppTheme.currentTheme.font_size_en_32
            color: AppTheme.currentTheme.color_cyan_primary
            font.weight: Font.DemiBold
            font.family: "Gilroy"
            text: contentValue
        }

        Text {
            id: descText
            anchors.top: contentText.bottom
            anchors.topMargin: 16
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.rightMargin: 12
            wrapMode: Text.WordWrap
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
            text: PenTr.wrong_word_tips
        }
    }

    function parseDicData() {
        if (contentValue == "") {
            contentText.text = dicData.origin;
        }
    }

    Component.onCompleted: {
        parseDicData();
    }
}
