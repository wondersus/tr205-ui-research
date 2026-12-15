import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: zhNormalWordItem
    anchors.fill: parent

    property var dicData: null
    property var contentValue: ""

    property var synonymValue: ""
    property var antonymValue: ""

    property alias isAutoPlay: zhPhoneticItem.isAutoPlay
    property alias enableStitchBtn: stitchBtn.showEnable

    property string wordsPhonetic: ""
    property string wordsShengdiao: ""

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: favorBtn.height + contentItem.height + stitchBtn.height
                       + 4 + phoneticItem.height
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
                collectContent()
            }

            onClickToUncollect: {
                uncollectContent()
            }
        }

        ListView {
            id: wordListView
            height: 48
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: favorBtn.left
            anchors.rightMargin: 12
            anchors.verticalCenter: favorBtn.verticalCenter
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
                        pageStack.pushZhWordDetails(model.value, dicData,
                                                    model.value, model.type,
                                                    enableStitchBtn)
                    }
                }
            }
        }

        Item {
            id: phoneticItem
            anchors.top: wordListView.bottom
            width: parent.width
            height: (phoneticModel.count == 1
                     || phoneticModel.count == 0) ? 34 : 0
            clip: true

            ZhPhoneticItem {
                id: zhPhoneticItem
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.bottom: parent.bottom
                phonetic: wordsPhonetic
                words: wordsShengdiao
            }
        }

        Item {
            id: contentItem
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: phoneticItem.bottom
            height: phoneticListItem.height + synonymItem.height
                    + antonyItem.height + transListItem.height

            ZhPhoneticListItem {
                id: phoneticListItem
                width: parent.width
                anchors.top: parent.top
                phoneticModel: phoneticModel
                autoPlay: isAutoPlay
            }

            ZhSynonymItem {
                id: synonymItem
                width: parent.width
                anchors.top: phoneticListItem.bottom
                value: synonymValue
            }

            ZhAntonymItem {
                id: antonyItem
                width: parent.width
                anchors.top: synonymItem.bottom
                value: antonymValue
            }

            ZhTransListItem {
                id: transListItem
                width: parent.width
                anchors.top: antonyItem.bottom
                wordModel: usualModel
                titleName: contentValue
                canStitch: enableStitchBtn
            }
        }

        StitchBtn {
            id: stitchBtn
            anchors.top: contentItem.bottom

            onClicked: {
                pageStack.stitchSearchWord(contentValue)
            }
        }
    }

    ListModel {
        id: usualModel
    }

    ListModel {
        id: phoneticModel
    }

    ListModel {
        id: wordModel
    }

    function parseDicData() {
        if (contentValue == "") {
            contentValue = dicData.display[0].value
        }

        parseWordGroup(contentValue)

        for (var i = 0; i < dicData.data.length; ++i) {
            if (dicData.data[i].value == contentValue) {
                var content = dicData.data[i].content.word
                parseContent(content)
                return
            }
        }
    }

    function parseContent(content) {
        parseUsual(content)
        parsePhonetic(content)
        parseSynonym(content)
        parseAntonym(content)
    }

    function parsePhonetic(content) {
        if (content.phonetic === undefined) {
            wordsPhonetic = ""
            wordsShengdiao = contentValue
            return
        }

        for (var i = 0; i < content.phonetic.length; ++i) {
            var meanList = []
            for (var j = 0; j < content.phonetic[i].zh_mean_info_list.length; ++j) {
                var mean = content.phonetic[i].zh_mean_info_list[j].mean
                var example = content.phonetic[i].zh_mean_info_list[j].example

                if (example != undefined && example.length > 0) {
                    meanList.push({
                                      "mean": mean,
                                      "example": example[0]
                                  })
                } else {
                    meanList.push({
                                      "mean": mean,
                                      "example": ""
                                  })
                }
            }

            phoneticModel.append({
                                     "shengdiao": genWordsTTSText(
                                                      contentValue,
                                                      content.phonetic[i].shengdiao),
                                     "pinyin": content.phonetic[i].pinyin,
                                     "meanList": meanList
                                 })
        }

        if (phoneticModel.count == 1) {
            wordsPhonetic = phoneticModel.get(0).pinyin
            wordsShengdiao = phoneticModel.get(0).shengdiao
        } else if (phoneticModel.count == 0) {
            wordsPhonetic = ""
            wordsShengdiao = contentValue
        }
    }

    function genWordsTTSText(words, shengdiao) {
        if (words == "" || shengdiao == "") {
            return words
        }

        var list = shengdiao.split(" ")
        if (list.length != words.length) {
            return words
        }

        var ret = ""
        for (var i = 0; i < words.length; ++i) {
            ret += "<phoneme py=\"" + list[i] + "\">" + words[i] + "</phoneme>"
        }

        return ret
    }

    function parseWordGroup(content) {
        var list = content
        for (var i = 0; i < list.length; ++i) {
            wordModel.append({
                                 "value": list[i],
                                 "type": "singleWord"
                             })
        }
    }

    function parseSynonym(content) {
        if (content.synonym == undefined) {
            return
        }

        for (var i = 0; i < content.synonym.length; ++i) {
            synonymValue += content.synonym[i]
            if (i == (content.synonym.length - 1)) {
                synonymValue += ""
            } else {
                synonymValue += "、 "
            }
        }
    }

    function parseAntonym(content) {
        if (content.antonym == undefined) {
            return
        }

        for (var i = 0; i < content.antonym.length; ++i) {
            antonymValue += content.antonym[i]
            if (i == (content.antonym.length - 1)) {
                antonymValue += ""
            } else {
                antonymValue += "、 "
            }
        }
    }

    function parseUsual(content) {
        if (content.usual === undefined || content.usual.length === 0) {
            return
        }

        for (var i = 0; i < content.usual.length; ++i) {
            if (content.usual[i].values != undefined) {
                for (var j = 0; j < content.usual[i].values.length; ++j) {
                    var mean = ""
                    var phonetic = ""

                    if (content.usual[i].values[j].mean !== undefined) {
                        mean = content.usual[i].values[j].mean
                    }

                    if (content.usual[i].values[j].phonetic_text_usa !== undefined) {
                        phonetic = content.usual[i].values[j].phonetic_text_usa
                    }

                    if (mean !== "") {
                        var needAdd = true
                        for (var k = 0; k < usualModel.count; ++k) {
                            if (usualModel.get(k).word === mean) {
                                needAdd = false
                                break
                            }
                        }

                        if (needAdd) {
                            usualModel.append({
                                                  "word": mean,
                                                  "phonetic": phonetic
                                              })
                        }
                    }
                }
            }
        }
    }

    function checkCollectState() {
        favorBtn.isCollected = zhWordsManager.checkItemInList(contentValue)
    }

    function collectContent() {
        var details = ""

        if (dicData.display.length == 1
                && dicData.display[0].value == contentValue) {
            details = JSON.stringify(dicData)
        }

        zhWordsManager.addListItem(contentValue, "", details)
    }

    function uncollectContent() {
        zhWordsManager.deleteItemByDisplay(contentValue)
    }

    Component.onCompleted: {
        parseDicData()
        checkCollectState()
    }
}
