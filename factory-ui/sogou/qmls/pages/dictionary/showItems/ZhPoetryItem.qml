import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: zhPoetryItem
    anchors.fill: parent

    property var dicData: null
    property var contentValue: ""

    property string poetryTitle: ""
    property string poetryDynasty: ""
    property string poetryAuthor: ""
    property string poetryAllSentence: ""
    property string poetryAllExplanation: ""
    property string poetrySentenceExplanation: ""

    property alias isAutoPlay: playBtn.isAutoPlay
    property alias enableStitchBtn: stitchBtn.showEnable

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: favorBtn.height + playBtn.anchors.topMargin +
                       sentenceExplanationItem.height +
                       contentItem.height +
                       stitchBtn.height + 4 + wordListView.height
        clip: true

        ListView {
            id: wordListView
            height: 48
            anchors.top: parent.top
            anchors.topMargin: 8
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.rightMargin: 12
            orientation: ListView.Horizontal
            spacing: 8
            model: wordModel
            clip: true

            delegate: ZhText {
                anchors.verticalCenter: parent.verticalCenter
                fontSize: AppTheme.currentTheme.font_size_en_32
                text: model.value
                type: model.type

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pageStack.pushZhWordDetails(model.value, dicData, model.value, model.type, enableStitchBtn)
                    }
                }
            }
        }

        Item {
            id: sentenceExplanationItem
            anchors.top: wordListView.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            height: sentenceExplanationText.text == "" ? 0 : (sentenceExplanationText.height + 16)
            clip: true

            Text {
                id: sentenceExplanationText
                anchors.top: parent.top
                anchors.topMargin: 8
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.right: parent.right
                anchors.rightMargin: 12
                wrapMode: Text.Wrap
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                font.weight: Font.DemiBold
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                text: poetrySentenceExplanation
            }
        }

        FuncPlayBtn {
            id: playBtn
            width: 90
            height: visible ? 48 : 0
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.top: sentenceExplanationItem.bottom
            anchors.topMargin: visible ? 16 : 0
            playContent: contentValue
            isEnTTSLang: false
            visible: poetrySentenceExplanation != ""
        }

        FuncFavorBtn {
            id: favorBtn
            width: 90
            height: visible ? 48 : 0
            anchors.left: playBtn.right
            anchors.leftMargin: 12
            anchors.verticalCenter: playBtn.verticalCenter
            visible: poetrySentenceExplanation != ""

            onClickToCollect: {
                collectContent();
            }

            onClickToUncollect: {
                uncollectContent();
            }
        }

        Item {
            id: contentItem
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: favorBtn.bottom
            height: titleTipsText.height + titleTipsText.anchors.topMargin +
                    titleText.height + titleText.anchors.topMargin +
                    allPoetryText.height + 4 +
                    allExplanationTips.height + 24 +
                    allExplanationText.height + 4 + (playBtn2.visible ? playBtn2.height + 16 : 0)

            Text {
               id: titleTipsText
               anchors.left: parent.left
               anchors.leftMargin: 12
               anchors.top: parent.top
               anchors.topMargin: 16
               font.pixelSize: AppTheme.currentTheme.font_size_cn_16
               color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
               wrapMode: Text.Wrap
               text: qsTr("全诗原文：")
               clip: true
               height: allPoetryText.text == "" ? 0 : contentHeight
            }

            Text {
               id: titleText
               anchors.left: parent.left
               anchors.leftMargin: 12
               anchors.top: titleTipsText.bottom
               anchors.topMargin: 6
               wrapMode: Text.Wrap
               font.pixelSize: AppTheme.currentTheme.font_size_cn_18
               font.weight: Font.DemiBold
               color: AppTheme.currentTheme.color_gray_contrast_strongest_light
               text: "《" + poetryTitle + "》"
               clip: true
               height: poetryTitle == "" ? 0 : contentHeight
            }

            Text {
               id: dynastyAuthorText
               anchors.left: titleText.right
               anchors.leftMargin: 0
               anchors.verticalCenter: titleText.verticalCenter
               font.pixelSize: AppTheme.currentTheme.font_size_cn_16
               color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
               wrapMode: Text.Wrap
               text: " " + poetryDynasty + "·" + poetryAuthor
               clip: true
               height: (poetryDynasty == "" && poetryAuthor == "") ? 0 : contentHeight
            }

            Text {
                id: allPoetryText
                anchors.top: titleText.bottom
                anchors.topMargin: 4
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.right: parent.right
                anchors.rightMargin: 12
                wrapMode: Text.Wrap
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                font.weight: Font.DemiBold
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                text: poetryAllSentence
                height: text == "" ? 0 : contentHeight
            }

            Text {
               id: allExplanationTips
               anchors.top: allPoetryText.bottom
               anchors.topMargin: 24
               anchors.left: parent.left
               anchors.leftMargin: 12
               font.pixelSize: AppTheme.currentTheme.font_size_cn_16
               color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
               wrapMode: Text.Wrap
               text: qsTr("全诗译文：")
               clip: true
               height: allExplanationText.text == "" ? 0 : contentHeight
            }

            Text {
               id: allExplanationText
               anchors.top: allExplanationTips.bottom
               anchors.topMargin: 4
               anchors.left: parent.left
               anchors.leftMargin: 12
               anchors.right: parent.right
               anchors.rightMargin: 4
               wrapMode: Text.Wrap
               font.pixelSize: AppTheme.currentTheme.font_size_cn_18
               font.weight: Font.DemiBold
               color: AppTheme.currentTheme.color_gray_contrast_strongest_light
               text: poetryAllExplanation
               height: text == "" ? 0 : contentHeight
            }

            FuncPlayBtn {
                id: playBtn2
                width: 90
                height: visible ? 48 : 0
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.top: allExplanationText.bottom
                anchors.topMargin: 16
                playContent: contentValue
                isEnTTSLang: false
                visible: poetrySentenceExplanation == ""
            }

            FuncFavorBtn {
                id: favorBtn2
                width: 90
                height: visible ? 48 : 0
                anchors.left: playBtn2.right
                anchors.leftMargin: 12
                anchors.verticalCenter: playBtn2.verticalCenter
                visible: poetrySentenceExplanation == ""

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
            anchors.top: contentItem.bottom

            onClicked: {
                pageStack.stitchSearchWord(contentValue);
            }
        }
    }

    ListModel {
        id: wordModel
    }

    function parseDicData() {
        if (contentValue == "") {
            contentValue = dicData.display[0].value;
        }

        parseWordGroup(contentValue);

        for(var i = 0; i < dicData.data.length; ++i) {
            if (dicData.data[i].value == contentValue) {
                var content = dicData.data[i].content.poetry;
                parseContent(content);
                return;
            }
        }
    }

    function parseContent(content) {
        poetryTitle = content.poem_title;
        poetryDynasty =content.dynasty;
        poetryAuthor = content.author;
        poetryAllSentence = content.poem_all;
        poetryAllExplanation = content.poem_all_zh_explanation;
        poetrySentenceExplanation = content.poem_sentence_zh_explanation;
    }

    function parseWordGroup(content) {
        var list = content;
        for (var i = 0; i < list.length; ++i) {
            wordModel.append({value: list[i], type: "singleWord"})
        }
    }

    function checkCollectState() {
        var isCollected = zhWordsManager.checkItemInList(contentValue);
        favorBtn.isCollected = isCollected;
        favorBtn2.isCollected = isCollected;
    }

    function collectContent() {
        var details = "";

        if (dicData.display.length == 1 && dicData.display[0].value == contentValue) {
            details = JSON.stringify(dicData)
        }

        zhWordsManager.addListItem(contentValue, "", details);
    }

    function uncollectContent() {
        zhWordsManager.deleteItemByDisplay(contentValue);
    }

    Component.onCompleted: {
        parseDicData();
        checkCollectState();
    }
}
