import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

Item {
    id: enWordItem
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
        contentHeight: favorBtn.height + phoneticItem.height + usualItem.height
                       + exampleItem.height + stitchBtn.height + 4 + 8 +
                       exchangeInfoItem.height + transItem.height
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
            phonetic: enWordItem.phonetic
        }

        AppRollingText {
            id: contentText
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: speakBtn.left
            anchors.rightMargin: 12
            anchors.verticalCenter: favorBtn.verticalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_en_32
            color: AppTheme.currentTheme.color_cyan_primary
            font.family: "Gilroy Bold"
            text: contentValue
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignVCenter
        }

        EnPhoneticItem {
            id: phoneticItem
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.top: favorBtn.bottom
            anchors.topMargin: 4
            phonetic: enWordItem.phonetic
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

        Item {
            id: exchangeInfoItem
            width: parent.width
            anchors.top: usualItem.bottom
            height: infoText.text == "" ? 0 : infoText.height
            clip: true

            Text {
                id: infoText
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.right: parent.right
                anchors.rightMargin: 12
                anchors.bottom: parent.bottom
                wrapMode: Text.Wrap
                textFormat: Text.RichText
            }
        }

        EnExampleItem {
            id: exampleItem
            width: parent.width
            anchors.top: exchangeInfoItem.bottom
            model: exampleModel
            keyWords: contentValue
        }

        StitchBtn {
            id: stitchBtn
            anchors.top: exampleItem.bottom

            onClicked: {
                pageStack.stitchSearchWord(contentValue)
            }
        }
    }

    ListModel {
        id: usualModel
    }

    ListModel {
        id: exampleModel
    }

    function parseDicData() {
        if (contentValue == "") {
            contentValue = dicData.display[0].value
            transText.text = dicData.translation
        }

        for (var i = 0; i < dicData.data.length; ++i) {
            if (dicData.data[i].value == contentValue) {
                var content = dicData.data[i].content[0]
                if (content === undefined) {
                    if (transText.text === "") {
                        transText.text = searchManager.transEn2Zh(contentValue)
                    }
                } else {
                    transText.text = "";
                }
                parseContent(content)
                return
            }
        }
    }

    function parseContent(content) {
        if (content === undefined) {
            return;
        }

        parseUsual(content)
        parseExample(content)
        parsePhonetic(content)
        parseExchangeInfo(content)
    }

    function parseExample(content) {
        if (content.bilingual_example === undefined) {
            return;
        }

        for (var i = 0; i < content.bilingual_example.length; ++i) {
            exampleModel.append({
                                    "en": content.bilingual_example[i].en,
                                    "zh": content.bilingual_example[i].zh
                                })
        }
    }

    function parsePhonetic(content) {
        if (content.phonetic === undefined) {
            return;
        }

        for (var i = 0; i < content.phonetic.length; ++i) {
            if (content.phonetic[i].type == "usa") {
                phonetic = content.phonetic[i].text
                audioPath = content.phonetic[i].filename
                return
            }
        }
    }

    function parseUsual(content) {
        if (content.usual === undefined) {
            return;
        }

        for (var i = 0; i < content.usual.length; ++i) {
            usualModel.append({
                                  "pos": content.usual[i].pos,
                                  "value": content.usual[i].values[0]
                              })
        }
    }

    function parseExchangeInfo(content) {
        var ret = "";

        if (content.exchange_info === undefined) {
            return ret;
        }

        function parseOneInfo(title, key) {
            if (content.exchange_info[key] != undefined &&
                    content.exchange_info[key].length > 0) {
                var value = " " + content.exchange_info[key][0] + "   ";

                var fontSize = AppTheme.currentTheme.font_size_cn_16;
                var color = AppTheme.currentTheme.color_gray_contrast_strong_dark;

                var titleRet = "<span style='color:titleColor;font-size:titleSizepx;font-family:Noto Sans CJK SC'>titleText</span>";
                titleRet = titleRet.replace("titleColor", color);
                titleRet = titleRet.replace("titleSize", fontSize);
                titleRet = titleRet.replace("titleText", title);

                fontSize = AppTheme.currentTheme.font_size_en_20;
                color = AppTheme.currentTheme.color_gray_contrast_strongest_light;

                var valueRet = "<span style='color:valueColor;font-size:valueSizepx;font-family:Gilroy SemiBold'> valueText  </span>"
                valueRet = valueRet.replace("valueColor", color);
                valueRet = valueRet.replace("valueSize", fontSize);
                valueRet = valueRet.replace("valueText", value);

                ret += (titleRet + valueRet);
            }
        }

        parseOneInfo("[原形]", "word_proto");
        parseOneInfo("[第三人称单数]", "word_third");
        parseOneInfo("[现在分词]", "word_ing");
        parseOneInfo("[过去分词]", "word_done");
        parseOneInfo("[过去式]", "word_past");
        parseOneInfo("[复数]", "word_pl");
        parseOneInfo("[比较级]", "word_er");
        parseOneInfo("[最高级]", "word_est");

        infoText.text = ret;
        return ret;
//        word_third:单数第三人称
//        word_ing:ing形式
//        word_done:过去分词
//        word_past:过去式
//        word_pl:复数
//        word_er:比较级
//        word_est:最高级
//        word_proto:原型
    }

    function checkCollectState() {
        favorBtn.isCollected = enWordsManager.checkItemInList(contentValue);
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
        parseDicData()
        checkCollectState();
    }
}
