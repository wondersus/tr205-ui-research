import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: enWrongWordItem
    anchors.fill: parent

    property var dicData: null
    property var contentValue: ""

    property alias enableStitchBtn: stitchBtn.showEnable

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: contentText.height + descText.height +
                       stitchBtn.height + 16 + 12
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
            font.family: "Gilroy Bold"
            text: contentValue
        }

        Text {
            id: descText
            anchors.top: contentText.bottom
            anchors.topMargin: 12
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.rightMargin: 12
            wrapMode: Text.WordWrap
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
            text: PenTr.wrong_word_tips
            lineHeight: 0.8
        }

        StitchBtn {
            id: stitchBtn
            anchors.top: descText.bottom

            onClicked: {
                pageStack.stitchSearchWord(contentValue);
            }
        }
    }

    function parseDicData() {
        if (contentValue == "") {
            contentText.text = dicData.display[0].value;
        }
    }

    Component.onCompleted: {
        parseDicData();
    }
}
