import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.RecorderDefine 1.0

import "../../AppUI"
import "../../translator"
import "../../popups"
import "../../settings"
import "../../files/waveHelper.js" as WaveHelper

Item {
    anchors.fill: parent

    property bool isLoading: false
    property bool canRecord: true

    property string finalResult: ""
    property string partialResult: ""

    property var waver: null
    property bool inited: false

    onInitedChanged: {
        if (inited) {
            waver.start()
            waver.setNoise(0.1)
        }
    }

    function startRecord() {
        if (!globalManager.netAvailable) {
            connectNetconfirm.open()
            return
        }

        if (!canRecord) {
            return
        }

        console.log("startRecord")
        delayTimer.restart()
        partialResult = ""
        finalResult = ""
        canRecord = false
        countDownTimer.start()
        devManager.setVolumeEnabled(false)
        devManager.setScrBrightTimeTimerEnabled(false)
        recorderManager.setUserScenario(RecorderDefine.AsrVpaMode)
        recorderManager.setLanguageCode("zh-cmn-Hans-CN")
        recorderManager.setRecordMode(1)
        recorderManager.startRecord()
    }

    function stopRecord() {
        console.log("stopRecord")
        if (delayTimer.running) {
            console.log("stop vpa record too fast, cancel stop")
            return
        }

        countDownTimer.stop()
        devManager.setVolumeEnabled(true)
        devManager.setScrBrightTimeTimerEnabled(true)
        recorderManager.stopRecord()
    }

    function reset() {
        txtSpeak.text = ""
        partialResult = ""
        finalResult = ""
        canRecord = true
        isLoading = false
        countDownTimer.stop()
        devManager.setVolumeEnabled(true)
        devManager.setScrBrightTimeTimerEnabled(true)
        recorderManager.stopRecord()
    }

    function formatText(finalRet, partialRet) {
        var text = "<span style='color:#ffe8e8e9'>" + finalRet + "</span>"
        text += "<span style='color:#80e8e8e9'>" + partialRet + "</span>"
        txtSpeak.text = text
    }

    function requestQA() {
        var transText = finalResult + partialResult

        if (transText === "") {
            txtSpeak.text = ""
            partialResult = ""
            finalResult = ""
            canRecord = true
        } else {
            isLoading = true
            wikiManager.requestTeemoQA(transText)
        }
    }

    Timer {
        id: delayTimer
        repeat: false
        interval: 500
    }

    Connections {
        target: globalManager
        ignoreUnknownSignals: true

        onStopRecord: stopRecord()
    }

    Connections {
        target: recorderManager
        ignoreUnknownSignals: true

        onNetworkError: {
            stopRecord()
            loader.sourceComponent = guideComp
            toast.open()
        }

        onRecordSplChanged: {
            if (waver) {
                waver.setNoise(spl)
            }
        }

        onNotifyAsrResult: {
            if (isFinal) {
                finalResult += text
                partialResult = ""
                formatText(finalResult, partialResult)
            } else {
                if (text === "") {
                    return
                }

                partialResult = text
                formatText(finalResult, partialResult)
            }
        }

        onAsrStoped: requestQA()
    }

    Connections {
        target: wikiManager
        ignoreUnknownSignals: true

        onTeemoQARequested: {
            console.log("onTeemoQARequested: ", result)

            if (result != 0) {
                isLoading = false
                loader.sourceComponent = answerComp
                loader.item.intention = "CHAT"

                var transText = finalResult + partialResult
                var answerData = PenSettings.sampleVpaAnswer[PenSettings.randomNum(
                                                                 1, 5)]
                loader.item.queryText = transText
                loader.item.answer = answerData.answer
                player.source = answerData.audio_url
            } else {
                loader.sourceComponent = answerComp
                loader.item.intention = intention
                loader.item.queryText = queryText

                var answer = JSON.parse(answerText)
                loader.item.answer = answer
                wikiManager.synthesizeText(answer.answer_text)
            }
        }
    }

    Flickable {
        width: parent.width
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 40
        contentHeight: txtSpeak.textHeight
        contentY: contentHeight > 100 ? contentHeight - 100 : 0
        clip: true

        AppText {
            id: txtSpeak
            anchors {
                top: parent.top
                topMargin: 8
                left: parent.left
                leftMargin: 12
                right: parent.right
                rightMargin: 12
            }
            wrapMode: Text.Wrap
            font.pixelSize: AppTheme.currentTheme.font_size_cn_22
            font.weight: Font.DemiBold
            textFormat: Text.RichText
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
            text: PenTr.you_say
        }
    }

    AppRotationImage {
        id: imgLoading
        visible: isLoading
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        anchors.horizontalCenter: parent.horizontalCenter
        source: AppTheme.currentTheme.icon_loading
    }

    Canvas {
        id: canvas
        visible: !isLoading
        width: parent.width
        height: 32
        anchors.bottom: parent.bottom

        onPaint: {
            if (inited) {
                return
            }

            waver = new WaveHelper.SiriWave(canvas)
            waver.stop()

            inited = true
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            stopRecord()

            if (partialResult === "" && finalResult === "") {
                loader.sourceComponent = guideComp
            }
        }
    }

    Timer {
        id: timerTips
        interval: 3000
        repeat: false
        onTriggered: {
            if (partialResult === "" && finalResult === "") {
                txtSpeak.text = PenTr.listen_and_ask
            }
        }
    }

    Timer {
        id: timerGuide
        interval: 6000
        repeat: false
        onTriggered: {
            stopRecord()

            if (partialResult === "" && finalResult === "") {
                loader.sourceComponent = guideComp
            }
        }
    }

    Timer {
        id: countDownTimer
        interval: 30000
        repeat: false

        onTriggered: {
            stopRecord()

            if (partialResult === "" && finalResult === "") {
                loader.sourceComponent = guideComp
            }
        }
    }

    Component.onCompleted: {
        timerTips.start()
        timerGuide.start()
        startRecord()
    }

    Component.onDestruction: {
        reset()
    }
}
