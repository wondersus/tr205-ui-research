import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"
import "../../popups"

import com.sogou.PingDefine 1.0

AppPage {
    id: dictionaryMainPage

    leftBarHidden: false
    title: PenTr.dictionary

    property var dicData: ""
    property string stitchWord: ""
    readonly property bool isDicMainPage: true

    property string state: "waittingState"

    property bool autoScan: false

    property int queryId: -100
    property bool queryDone: false
    property string queryResult: ""

    function parseResult(result) {
        if (result === "") {
            stitchWord = ""
            state = "waittingState"
            return
        }

        //        console.log("result: " + result)
        dicData = JSON.parse(result)

        saveToHistory(result, dicData)

        if (dicData.language == "en") {
            parseEnResult()
        } else if (dicData.language == "zh") {
            parseZhResult()
        } else {
            console.log("parse the unsupport language: " + dicData.language)
        }
    }

    function saveToHistory(result, jsonData) {
        if (jsonData.origin == "") {
            return
        }
        historyManager.addListItem(jsonData.origin, "", result)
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

        pingManager.pingClickEvent(
                    PingDefine.PING_EVENT_DICTIONARY_SEARCH_EN_WORD)
    }

    function parseZhResult() {
        if (dicData.type == "singleWord") {
            resultLoader.sourceComponent = zhSingleWordItem
        } else if (dicData.type == "nameWord") {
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

        pingManager.pingClickEvent(
                    PingDefine.PING_EVENT_DICTIONARY_SEARCH_ZH_WORD)
    }

    function stitchSearchWord(word) {
        continueTimer.stop()
        stitchWord = word
        scanResultText.contentText = word
        resultLoader.sourceComponent = null
    }

    ScanResultText {
        id: scanResultText
        anchors.fill: parent
        visible: resultLoader.sourceComponent === null
    }

    Loader {
        id: resultLoader
        anchors.fill: parent
    }

    // en
    Component {
        id: enSentenceCmp
        EnSentenceItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: enWordGroupItem
        EnWordGroupItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: enWordItem
        EnWordItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: enWrongWordItem
        EnWrongWordItem {
            dicData: dictionaryMainPage.dicData
        }
    }

    // zh
    Component {
        id: zhIdiomWordItem
        ZhIdiomWordItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: zhNameWordItem
        ZhNameWordItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: zhNormalWordItem
        ZhNormalWordItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: zhPoetryItem
        ZhPoetryItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: zhPoetryWordItem
        ZhPoetryWordItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: zhSingleWordItem
        ZhSingleWordItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: zhSentenceItem
        ZhSentenceItem {
            isAutoPlay: configManager.isAutoVoice
            dicData: dictionaryMainPage.dicData
        }
    }

    Component {
        id: dicInviladItem
        DicInvalidItem {
            dicData: dictionaryMainPage.dicData
        }
    }

    Connections {
        target: dicManager
        ignoreUnknownSignals: true

        onOcrResult: {
            console.log("receive ocr result: " + result + " #final: " + isFinal)

            var contentValue = ""

            if (stitchWord == "") {
                contentValue = result
            } else if(stitchWord[stitchWord.length - 1] === "-") {
                contentValue = stitchWord.slice(0, stitchWord.length - 1) + result
            } else {
                contentValue = stitchWord + " " + result
            }

            scanResultText.contentText = contentValue

            if (isFinal) {
                if (contentValue == "") {
                    toast.open()
                    state = "waittingState"
                    return
                }

                if (configManager.isFoldLineScan) {
                    continueTimer.start()
                }

                searchManager.addQueryTask(contentValue, queryId)

                if (configManager.isFoldLineScan) {
                    stitchWord = scanResultText.contentText
                    state = "waittingContinueState"
                } else {
                    stitchWord = ""
                    state = "waittingState"
                }
            }
        }
    }

    Connections {
        target: devManager
        ignoreUnknownSignals: true

        onCameraOpened: {
            if (AppSettings.isPopupShow && updateManager.getAlert() === 1) {
                return
            }

            if (recorderManager.isRecording) {
                return;
            }

            console.log("receive camera opened signal, cur state: " + state)
            if (state == "waittingState") {
                startScan()
            } else if (state == "waittingContinueState") {
                continueScan()
            } else {
                console.log("cur state can not start ocr, the state is: " + state)
            }
        }

        onCameraClosed: {
            console.log("receive camera closed signal, cur state: " + state)
            if (state == "scanningState") {
                stopScan()
            }
        }
    }

    Connections {
        target: searchManager
        ignoreUnknownSignals: true

        onQueryDone: {
            console.log("receive query result, cur state: " + state + " id: "
                        + id + " queryId: " + queryId)
            if (id == queryId && state != "scanningState") {
                queryDone = true
                queryResult = result
                parseResult(queryResult)
            }
        }
    }

    Timer {
        id: continueTimer
        interval: 2000
        repeat: false

        onTriggered: {
            console.log("continue time is triggered, cur state: " + state
                        + " query done: " + queryDone)
            stitchWord = ""
            state = "waittingState"
        }
    }

    function startScan() {
        state = "scanningState"
        devManager.onCameraLed()
        toast.close()
        queryDone = false
        queryId = searchManager.getQueryId()
        devManager.openScr()
        devManager.setScrBrightTimeTimerEnabled(false)
        if (autoScan) {
            autoScan = false
        } else {
            pageStack.popToDicMainPage()
        }
        resultLoader.sourceComponent = null
        dicManager.start()
        pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_SEARCH_WORD)
    }

    function continueScan() {
        state = "scanningState"
        devManager.onCameraLed()
        toast.close()
        queryDone = false
        queryId = searchManager.getQueryId()
        continueTimer.stop()
        devManager.openScr()
        devManager.setScrBrightTimeTimerEnabled(false)
        scanResultText.contentText = stitchWord
        resultLoader.sourceComponent = null
        dicManager.start()
        pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_SEARCH_WORD)
    }

    function stopScan() {
        resultLoader.sourceComponent = null
        dicManager.stop()
        devManager.setScrBrightTimeTimerEnabled(true)
    }

    Component.onCompleted: {
        if (autoScan) {
            startScan()
        }
    }

    onSlidePopped: {
        stopAllEngine();
    }

    onPopped: {
        stopAllEngine();
    }

    function stopAllEngine() {
        toast.close()
        AppSettings.isPopupShow = false

        if (state == "scanningState") {
            dicManager.stop()
        }

        searchManager.clearQueryTask()
        devManager.setScrBrightTimeTimerEnabled(true)
    }

    AppToast {
        id: toast
        autoClose: true
        contentText: PenTr.scan_no_result
    }
}
