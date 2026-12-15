import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: dictionaryShowPage

    property var dicData: null
    property var contentValue: ""
    property bool canStitch: true

    Loader {
        id: resultLoader
        anchors.fill: parent
    }

    // en
    Component {
        id: enSentenceCmp
        EnSentenceItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: enWordGroupItem
        EnWordGroupItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: enWordItem
        EnWordItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: enWrongWordItem
        EnWrongWordItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    // zh
    Component {
        id: zhIdiomWordItem
        ZhIdiomWordItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: zhNameWordItem
        ZhNameWordItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: zhNormalWordItem
        ZhNormalWordItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: zhPoetryItem
        ZhPoetryItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: zhPoetryWordItem
        ZhPoetryWordItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: zhSingleWordItem
        ZhSingleWordItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: zhSentenceItem
        ZhSentenceItem {
            dicData: dictionaryShowPage.dicData
            enableStitchBtn: dictionaryShowPage.canStitch
        }
    }

    Component {
        id: dicInviladItem
        DicInvalidItem {
            dicData: dictionaryShowPage.dicData
        }
    }

    function parseResult() {
        if (dicData == null) {
            console.log("the dicData is null.")
            return;
        }

        if (dicData.language == "en") {
            parseEnResult();
        } else if(dicData.language == "zh") {
            parseZhResult();
        } else {
            console.log("parse the unsupport language: " + dicData.language)
        }
    }

    function parseEnResult() {
        if (dicData.type == "sentence") {
            resultLoader.sourceComponent = enSentenceCmp
        } else if (dicData.type == "wordGroup") {
            resultLoader.sourceComponent = enWordGroupItem
        } else if (dicData.type == "word") {
            resultLoader.sourceComponent = enWordItem
        } else if (dicData.type == "wrongWord") {
            resultLoader.sourceComponent = enWrongWordItem
        } else {
            resultLoader.sourceComponent = dicInviladItem
            console.log("parseEnResult parse the wrong dic type:" + dicData.type)
        }
    }

    function parseZhResult() {
        if (dicData.type == "singleWord") {
            resultLoader.sourceComponent = zhSingleWordItem
        } else if (dicData.type == "nameWord"){
            resultLoader.sourceComponent = zhNameWordItem
        } else if (dicData.type == "idiomWord") {
            resultLoader.sourceComponent = zhIdiomWordItem
        } else if (dicData.type == "poetryWord") {
            resultLoader.sourceComponent = zhPoetryWordItem
        } else if (dicData.type == "normalWord") {
            resultLoader.sourceComponent = zhNormalWordItem
        } else if (dicData.type == "poetry") {
            resultLoader.sourceComponent = zhPoetryItem
        } else if (dicData.type == "sentence") {
            resultLoader.sourceComponent = zhSentenceItem
        } else {
            resultLoader.sourceComponent = dicInviladItem
            console.log("parseZhResult parse the wrong dic type:" + dicData.type)
        }
    }

    Component.onCompleted: {
        parseResult()
    }
}
