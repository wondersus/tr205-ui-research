import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: exampleItem
    height: model.count == 0 ? 0 : listView.height + titleText.height + 12 + 20
    property alias model: listView.model
    property string keyWords: ""

    clip: true

    Text {
        id: titleText
        anchors.top: parent.top
        anchors.topMargin: 20
        anchors.left: parent.left
        anchors.leftMargin: 12
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: PenTr.bilingual_example
    }

    ListView {
        id: listView
        anchors.top: titleText.bottom
        anchors.topMargin: 12
        anchors.left: parent.left
        anchors.right: parent.right
        height: contentHeight
        interactive: false
        spacing: 8

        delegate: Item{
            width: exampleItem.width
            height: enTex.height + zhText.height + 8
            Text {
                id: indexText
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.top:enTex.top
                anchors.topMargin: 2
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                font.family: "Gilroy"
                text: exampleItem.model.count === 1 ? "" : (index + 1) + "."
            }

            PlayBtn {
                id: playBtn
                anchors.right: parent.right
                anchors.rightMargin: 12
                anchors.top: parent.top
                anchors.topMargin: 4
                playContent: model.en
                isExampleTTS: true
            }

            Text {
                id: enTex
                anchors.left: parent.left
                anchors.leftMargin: indexText.text == "" ? 12 : 32
                anchors.right: parent.right
                anchors.rightMargin: 52
                anchors.top: parent.top
                verticalAlignment: Text.AlignTop
                wrapMode: Text.Wrap
                font.pixelSize: AppTheme.currentTheme.font_size_en_20
                font.family: "Gilroy SemiBold"
                lineHeight: 0.8
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                text: highLightKeyWords(model.en, keyWords)
            }

            Text {
                id: zhText
                anchors.top: enTex.bottom
                anchors.topMargin: 4
                anchors.left: parent.left
                anchors.leftMargin: indexText.text == "" ? 12 : 32
                anchors.right: parent.right
                anchors.rightMargin: 52
                verticalAlignment: Text.AlignTop
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
                wrapMode: Text.Wrap
                lineHeight: 0.8
                text: model.zh
            }
        }
    }

    function highLightKeyWords(text, words) {
        var reg = new RegExp("\\b" + words +"\\b", "gi");
        return text.replace(reg, "<font color='#14E0FF'>" + "$&" + " </font>");
    }
}
