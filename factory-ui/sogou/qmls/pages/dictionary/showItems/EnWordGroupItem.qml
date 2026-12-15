import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

Item {
    id: enWordGroupItem
    anchors.fill: parent

    property var dicData: null
    property var contentValue: ""

    property string phonetic: ""
    property string audioPath: ""

    property alias isAutoPlay: phoneticItem.isAutoPlay
    property alias enableStitchBtn: stitchBtn.showEnable

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: favorBtn.height + phoneticItem.height +
                       usualItem.height + exampleItem.height +
                       stitchBtn.height + 4  + 8 + transItem.height
        clip: true

        FuncFavorBtn {
            id: favorBtn
            width: 48
            height: 48
            anchors.right: parent.right
            anchors.rightMargin: 12
            anchors.top: parent.top
            anchors.topMargin: 8

            onClickToCollect: {
                collectContent();
            }

            onClickToUncollect: {
                uncollectContent();
            }
        }

        FuncSpeakBtn {
            id: speakBtn
            width: 48
            height: 48
            anchors.right: favorBtn.left
            anchors.rightMargin: 12
            anchors.verticalCenter: favorBtn.verticalCenter
            word: contentValue
            phonetic: enWordGroupItem.phonetic
        }

        ListView {
            id: wordListView
            height: 40
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: speakBtn.left
            anchors.rightMargin: 12
            anchors.verticalCenter: favorBtn.verticalCenter
            orientation: ListView.Horizontal
            spacing: 8
            model: wordModel
            clip: true

            delegate: EnText {
                anchors.verticalCenter: parent.verticalCenter
                fontSize: AppTheme.currentTheme.font_size_en_32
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

        EnPhoneticItem {
            id: phoneticItem
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.top: favorBtn.bottom
            anchors.topMargin: 4
            phonetic: enWordGroupItem.phonetic
            words: contentValue
        }

        Item {
            id: transItem
            anchors.top: phoneticItem.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            height: transText.text == "" ? 0 : (transText.height + 8)
            clip: true

            Text {
                id: transText
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.right: parent.right
                anchors.rightMargin: 12
                anchors.bottom: parent.bottom
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                font.weight: Font.DemiBold
                wrapMode: Text.Wrap
            }
        }

        EnUsualItem {
            id: usualItem
            width: parent.width
            anchors.top: transItem.bottom
            model: usualModel
        }

        EnExampleItem {
            id: exampleItem
            width: parent.width
            anchors.top: usualItem.bottom
            model: exampleModel
            keyWords: contentValue
        }

        StitchBtn {
            id: stitchBtn
            anchors.top: exampleItem.bottom

            onClicked: {
                pageStack.stitchSearchWord(contentValue);
            }
        }
    }

    ListModel {
        id: usualModel
    }

    ListModel {
        id: exampleModel
    }

    ListModel {
        id: wordModel
    }

    function parseDicData() {
        if (contentValue == "") {
            contentValue = dicData.display[0].value;
            transText.text = dicData.translation
        }

        parseWordGroup(contentValue);

        for(var i = 0; i < dicData.data.length; ++i) {
            if (dicData.data[i].value == contentValue) {
                var content = dicData.data[i].content[0];
                if (content === undefined) {
                    if (transText.text === "") {
                        transText.text = searchManager.transEn2Zh(contentValue)
                    }
                } else {
                    transText.text = "";
                }
                parseContent(content);
                return;
            }
        }
    }

    function parseContent(content) {
        if (content === undefined) {
            return;
        }

        parseUsual(content);
        parseExample(content);
        parsePhonetic(content);
    }

    function checkCollectState() {
        favorBtn.isCollected = enWordsManager.checkItemInList(contentValue);
    }

    function parseExample(content) {
        if (content.bilingual_example === undefined) {
            return;
        }

        for (var i = 0; i < content.bilingual_example.length; ++i) {
            exampleModel.append({en: content.bilingual_example[i].en,
                                 zh: content.bilingual_example[i].zh})
        }
    }

    function parsePhonetic(content) {
        if (content.phonetic === undefined) {
            return;
        }

        for (var i = 0; i < content.phonetic.length; ++i) {
            if (content.phonetic[i].type == "usa") {
                phonetic = content.phonetic[i].text;
                audioPath = content.phonetic[i].filename;
                return;
            }
        }
    }

    function parseWordGroup(content) {
        var list = content.split(" ");
        for (var i = 0; i < list.length; ++i) {
            wordModel.append({value: list[i], type: "word"})
        }
    }

    function parseUsual(content) {
        if (content.usual === undefined) {
            return;
        }

        for (var i = 0; i < content.usual.length; ++i) {
            usualModel.append({pos: content.usual[i].pos,
                               value: content.usual[i].values[0]})
        }
    }

    function collectContent() {
        var details = "";

        if (dicData.display.length == 1 && dicData.display[0].value == contentValue) {
            details = JSON.stringify(dicData)
        }

        enWordsManager.addListItem(contentValue, "", details);
    }

    function uncollectContent() {
        enWordsManager.deleteItemByDisplay(contentValue);
    }

    Component.onCompleted: {
        parseDicData();
        checkCollectState();
    }
}
