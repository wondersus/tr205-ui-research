import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: zhTransListItem
    height: wordModel.count === 0 ?
                0 : (12 + titleText.height + listView.height)
    property alias wordModel: listView.model

    property bool canStitch: false
    property string titleName: ""

    clip: true

    Text {
        id: titleText
        anchors.top: parent.top
        anchors.topMargin: 0
        anchors.left: parent.left
        anchors.leftMargin: 12
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: qsTr("英文翻译")
    }

    ListView {
        id: listView
        anchors.top: titleText.bottom
        anchors.topMargin: 12
        anchors.left: parent.left
        anchors.right: parent.right
        height: contentHeight
        interactive: false
        spacing: 6

        delegate: Item{
            width: zhTransListItem.width
            height: wordText.height

            Text {
                id: wordText
                width: lengthText.width >= 260 ? 260 : lengthText.width
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_en_22
                color: AppTheme.currentTheme.color_cyan_primary
                font.family: "Gilroy Bold"
                elide: Text.ElideRight
                text: model.word

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        queryWords(model.word)
                    }
                }
            }

            Text {
                id: lengthText
                width: contentWidth
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_en_22
                color: AppTheme.currentTheme.color_cyan_primary
                font.family: "Gilroy Bold"
                text: model.word
                opacity: 0
            }

            PlayBtn {
                id: playBtn
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: wordText.right
                anchors.leftMargin: 16
                playContent: model.word
            }

            Text {
                id: phoneticText
                anchors.left: playBtn.right
                anchors.leftMargin: 4
                anchors.right: parent.right
                anchors.rightMargin: 12
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_en_18
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                text: model.phonetic === "" ? "" : PenTr.usa_phonetic + "/" + model.phonetic + "/"
                font.family: "Gilroy"
                elide: Text.ElideRight
            }
        }
    }

    function queryWords(word) {
        var result = searchManager.query(word);
        pageStack.pushDictionaryPage(titleName,
                                     word,
                                     result,
                                     canStitch)
    }
}
