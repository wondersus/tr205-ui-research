import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

Item {
    id: enSentenceItem
    anchors.fill: parent

    property var dicData: null
    property var contentValue: ""

    property alias isAutoPlay: playBtn.isAutoPlay
    property alias enableStitchBtn: stitchBtn.showEnable

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: wordListView.height + transText.height +
                       funcItem.height + stitchBtn.height + 8 + 16
        clip: true

        ListView {
            id: wordListView
            height: 40
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            orientation: ListView.Horizontal
            model: dataModel
            spacing: 8
            clip: true

            delegate: EnText {
                anchors.verticalCenter: parent.verticalCenter
                fontSize: AppTheme.currentTheme.font_size_en_28
                text: model.value
                type: model.type

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pageStack.pushEnWordDetails(model.value, dicData, model.value, model.type, enableStitchBtn)
                    }
                }
            }
        }

        Text {
            id: transText
            anchors.top: wordListView.bottom
            anchors.topMargin: 8
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.rightMargin: 12
            wrapMode: Text.Wrap
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
            font.weight: Font.DemiBold
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        }

        Item {
            id: funcItem
            width: parent.width
            height: 48
            anchors.top: transText.bottom
            anchors.topMargin: 16

            FuncPlayBtn {
                id: playBtn
                anchors.left: parent.left
                anchors.leftMargin: 12
                playContent: contentValue
            }

//            FuncSpeakBtn {
//                anchors.left: parent.left
//                anchors.leftMargin: 114
//                word: contentValue
//                phonetic: ""
//            }

            FuncFavorBtn {
                id: favorBtn
//                anchors.right: parent.right
//                anchors.rightMargin: 12

                anchors.left: parent.left
                anchors.leftMargin: 114

                onClickToCollect: {
                    collectContent();
                }

                onClickToUncollect: {
                    uncollectContent();
                }
            }
        }

        StitchBtn {
            id: stitchBtn
            anchors.top: funcItem.bottom

            onClicked: {
                pageStack.stitchSearchWord(contentValue);
            }
        }
    }

    ListModel {
        id: dataModel
    }

    function parseDicData() {
        transText.text = dicData.translation
        contentValue = dicData.origin
        for (var i = 0; i < dicData.display.length; ++i) {
            dataModel.append({value: dicData.display[i].value, type: dicData.display[i].type})
        }
    }

    function checkCollectState() {
        favorBtn.isCollected = enWordsManager.checkItemInList(contentValue);
    }

    function collectContent() {
        enWordsManager.addListItem(contentValue, "", JSON.stringify(dicData));
    }

    function uncollectContent() {
        enWordsManager.deleteItemByDisplay(contentValue);
    }

    Component.onCompleted: {
        parseDicData()
        checkCollectState();
    }
}
