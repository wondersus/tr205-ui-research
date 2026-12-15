import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: singleWordItem
    anchors.fill: parent

    property var dicData: null
    property var contentValue: ""

    property var synonymValue: ""
    property var antonymValue: ""
    property var phraseValue: ""

    property string shengdiao: ""
    property string phonetic: ""

    property alias isAutoPlay: zhPhoneticItem.isAutoPlay
    property alias enableStitchBtn: stitchBtn.showEnable

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: favorBtn.height + zhWorddetailsItem.height + contentItem.height
                       + stitchBtn.height + 4 + phoneticItem.height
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

        FuncGifBtn {
            id: gifBtn
            width: 48
            height: 48
            anchors.right: favorBtn.left
            anchors.rightMargin: 12
            anchors.verticalCenter: favorBtn.verticalCenter

            onPlaySingleWordGif: {
                console.log("curWord: " + contentValue + " play gif url: " + url)
            }
        }

        ZhWordGifItem {
            id: zhWordGifItem
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.verticalCenter: favorBtn.verticalCenter
            wordValue: contentValue
        }

        Item {
            id: phoneticItem
            anchors.top: zhWordGifItem.bottom
            width: parent.width
            height: (phoneticModel.count == 1
                     || phoneticModel.count == 0) ? 34 : 0
            clip: true

            ZhPhoneticItem {
                id: zhPhoneticItem
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.bottom: parent.bottom
                phonetic: singleWordItem.phonetic
                words: singleWordItem.shengdiao
            }
        }

        ZhWordDetailsItem {
            id: zhWorddetailsItem
            anchors.left: parent.left
            anchors.top: phoneticItem.bottom
        }

        Item {
            id: contentItem
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: zhWorddetailsItem.bottom
            height: phoneticListItem.height + synonymItem.height + antonyItem.height
                    + wordPhraseItem.height + transListItem.height

            ZhPhoneticListItem {
                id: phoneticListItem
                width: parent.width
                anchors.top: parent.top
                phoneticModel: phoneticModel
                autoPlay: isAutoPlay
            }

            ZhWordPhraseItem {
                id: wordPhraseItem
                width: parent.width
                anchors.top: phoneticListItem.bottom
                value: phraseValue
            }

            ZhSynonymItem {
                id: synonymItem
                width: parent.width
                anchors.top: wordPhraseItem.bottom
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
                var content = dicData.data[i].content.single_zh_char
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
        parseDetails(content)
        parsePhrase(content)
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
                                     "shengdiao": genWordTTSText(
                                                      contentValue,
                                                      content.phonetic[i].shengdiao),
                                     "pinyin": content.phonetic[i].pinyin,
                                     "meanList": meanList
                                 })
        }

        if (phoneticModel.count == 1) {
            singleWordItem.phonetic = phoneticModel.get(0).pinyin
            singleWordItem.shengdiao = phoneticModel.get(0).shengdiao
        } else if (phoneticModel.count == 0) {
            singleWordItem.phonetic = ""
            singleWordItem.shengdiao = contentValue
        }
    }

    function genWordTTSText(word, shengdiao) {
        if (shengdiao == "") {
            return word
        }

        var ret = "<phoneme py=\"" + shengdiao + "\">" + word + "</phoneme>"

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

    function parseDetails(content) {
        if (content.bihua !== undefined && content.bihua !== null) {
            zhWorddetailsItem.bihuaText = content.bihua
        }

        if (content.jiegou !== undefined && content.jiegou !== null) {
            zhWorddetailsItem.jiegouText = content.jiegou
        }

        if (content.bushou !== undefined && content.bushou !== null) {
            zhWorddetailsItem.bushouText = content.bushou
        }

        if (content.bishun !== undefined && content.bishun !== null) {
            zhWorddetailsItem.bishunText = content.bishun
        }

        if (content.bishun_gif !== undefined && content.bishun_gif !== null) {
            gifBtn.gifUrl = content.bishun_gif
        }
    }

    function parsePhrase(content) {
        if (content.phrase.head != "" && content.phrase.head != undefined) {
            var head = content.phrase.head.split("；")
            for (var i = 0; i < Math.min(5, head.length); ++i) {
                phraseValue += head[i] + "、"
            }
        }

        if (content.phrase.middle != "" && content.phrase.middle != undefined) {
            var middle = content.phrase.middle.split("；")
            for (var i = 0; i < Math.min(5, middle.length); ++i) {
                phraseValue += middle[i] + "、"
            }
        }

        if (content.phrase.tail != "" && content.phrase.tail != undefined) {
            var tail = content.phrase.tail.split("；")
            for (var i = 0; i < Math.min(5, tail.length); ++i) {
                phraseValue += tail[i] + "、"
            }
        }

        if (phraseValue.length > 0) {
            phraseValue = phraseValue.replace(/(.*)、/, '$1')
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
