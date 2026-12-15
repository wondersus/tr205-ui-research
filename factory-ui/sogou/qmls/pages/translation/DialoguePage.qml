import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9
import com.sogou.RecorderDefine 1.0

import "../../AppUI"
import "../../translator"
import "../../settings"
import "../../popups"
import "../../files/waveHelper.js" as WaveHelper

Rectangle {
    id: dialoguePage
    width: AppTheme.currentTheme.var_screen_height
    height: AppTheme.currentTheme.var_screen_width
    color: AppTheme.currentTheme.color_base_bg_primary

    property bool isFirst: true
    property bool isNetError: false

    property string finalResult: ""
    property string partialResult: ""
    property bool isLeftRecord: true

    property var waver: null
    property bool inited: false

    property var dialogueTransId: 0

    onInitedChanged: {
        if (inited) {
            waver.start()
            waver.setNoise(0.1)
        }
    }

    function startTransRecord(defaultSay, sourceCode, targetCode) {
        if (!devManager.getScrOpenCloseState()) {
            return
        }

        if (swipeView.currentIndex > 0) {
            return
        }

        if (guide.visible) {
            guide.close()
        }

        if (showPopup.visible) {
            showPopup.close()
        }

        if (!globalManager.netAvailable) {
            isNetError = true
            confirmNet.open()
            return
        }

        if (flickableRecord.visible) {
            return
        }

        if (isFirst) {
            isFirst = false
        }

        console.log("startTransRecord sourceCode: ", sourceCode,
                    "targetCode: ", targetCode)
        dialogueTransManager.sourceLangCode = sourceCode
        dialogueTransManager.targetLangCode = targetCode
        recorderManager.setUserScenario(RecorderDefine.AsrTransMode)
        recorderManager.setRecordMode(1)
        recorderManager.setLanguageCode(sourceCode)

        partialResult = ""
        finalResult = ""
        isNetError = false
        txtRecord.text = defaultSay

        devManager.setVolumeEnabled(false)
        devManager.setScrBrightTimeTimerEnabled(false)
        dialogueTransId = globalManager.getCurrentDateTime()

        dialogueTransManager.createDialogueTrans(
                    isLeftRecord, "", dialogueTransManager.sourceLangCode,
                    dialogueTransManager.targetLangCode)
        listView.currentIndex = listView.count - 1

        if (player.playbackState === Audio.PlayingState) {
            player.stop()
            waitTimer.start()
        } else {
            flickableRecord.visible = true
            recorderManager.startRecord()
            countDownTimer.start()
        }
    }

    function stopTransRecord() {
        if (swipeView.currentIndex > 0) {
            return
        }

        console.log("stopTransRecord")
        countDownTimer.stop()
        devManager.setVolumeEnabled(true)
        devManager.setScrBrightTimeTimerEnabled(true)
        recorderManager.stopRecord()
        txtRecord.text = ""
        flickableRecord.visible = false
        pingManager.addDialogueTransData(dialogueTransId,
                                         dialogueTransManager.sourceLangCode,
                                         dialogueTransManager.targetLangCode)
    }

    Timer {
        id: waitTimer
        repeat: false
        interval: 300

        onTriggered: {
            flickableRecord.visible = true
            recorderManager.startRecord()
            countDownTimer.start()
        }
    }

    function formatText(finalRet, partialRet) {
        var text = "<span style='color:%1'>".arg(
                    isLeftRecord ? "#FFF2F3FA" : "#FFADF4FF") + finalRet + "</span>"
        text += "<span style='color:%1'>".arg(
                    isLeftRecord ? "#80F2F3FA" : "#80ADF4FF") + partialRet + "</span>"
        txtRecord.text = text
    }

    function noTransData() {
        partialResult = ""
        finalResult = ""

        dialogueTransManager.removeLastItem()
        toast.contentText = PenTr.no_trans_data_tips
        toast.open()
    }

    function translateText(transText) {
        partialResult = ""
        finalResult = ""
        dialogueTransManager.updateSourcetext(transText)

        //        dialogueTransManager.createDialogueTrans(
        //                    isLeftRecord, transText,
        //                    dialogueTransManager.sourceLangCode,
        //                    dialogueTransManager.targetLangCode)
        //        listView.currentIndex = listView.count - 1
        if (globalManager.netAvailable) {
            dialogueTransManager.translateText(transText)
        }
    }

    Component.onDestruction: {
        recorderManager.stopRecord()
        countDownTimer.stop()
    }

    Component.onCompleted: {
        dialogueTransManager.sourceLangCode = dialogueLangManager.sourceLangCode
        dialogueTransManager.targetLangCode = dialogueLangManager.targetLangCode
        dialogueTransManager.initBuiltInData()
        listView.currentIndex = 0
    }

    Connections {
        target: recorderManager
        ignoreUnknownSignals: true

        onNetworkError: {
            if (isFirst) {
                return
            }

            partialResult = ""
            finalResult = ""
            isNetError = true
            dialogueTransManager.removeLastItem()

            console.log("networkError")
            toast.contentText = PenTr.network_weak_tips
            toast.open()
        }

        onRecordSplChanged: {
            if (waver) {
                waver.setNoise(spl)
            }
        }

        onNotifyAsrResult: {
            if (isFirst) {
                return
            }

            if (isFinal) {
                finalResult += text
                partialResult = ""
                formatText(finalResult, partialResult)
            } else {
                partialResult = text
                formatText(finalResult, partialResult)
            }

            var transText = finalResult + partialResult
            dialogueTransManager.updateSourcetext(transText)
        }

        onAsrStoped: {
            if (isFirst) {
                return
            }

            if (isNetError) {
                return
            }

            var transText = finalResult + partialResult
            if (transText !== "") {
                translateText(transText)
            } else {
                noTransData()
            }
        }
    }

    Connections {
        target: devManager
        ignoreUnknownSignals: true

        onLongVolUpPressed: {
            if (!PenSettings.pageStack.currentItem.isTransPage) {
                return
            }

            isLeftRecord = false
            startTransRecord(dialogueLangManager.targetLangTips,
                             dialogueLangManager.targetLangCode,
                             dialogueLangManager.sourceLangCode)
        }

        onLongVolDownPressed: {
            if (!PenSettings.pageStack.currentItem.isTransPage) {
                return
            }

            isLeftRecord = true
            startTransRecord(dialogueLangManager.sourceLangTips,
                             dialogueLangManager.sourceLangCode,
                             dialogueLangManager.targetLangCode)
        }

        onLongVolUpReleased: {
            if (!PenSettings.pageStack.currentItem.isTransPage) {
                return
            }

            if (isLeftRecord) {
                return
            }

            stopTransRecord()
        }

        onLongVolDownReleased: {
            if (!PenSettings.pageStack.currentItem.isTransPage) {
                return
            }

            if (!isLeftRecord) {
                return
            }

            stopTransRecord()
        }
    }

    Connections {
        id: transConnections
        target: dialogueTransManager
        ignoreUnknownSignals: true

        onTranslateTextDone: {
            if (flickableRecord.visible) {
                return
            }

            if (result === 0) {
                return
            }

            if (result == 28) {
                toast.contentText = PenTr.net_timeout
                toast.open()
            } else {
                toast.contentText = PenTr.net_error
                toast.open()
            }
        }

        onSynthesizeTextDone: {
            if (flickableRecord.visible) {
                return
            }

            if (result === 0) {
                player.source = globalManager.toUrl(pathUrl)
                listView.playIndex = listView.currentIndex
                return
            }

            if (result == 28) {
                toast.contentText = PenTr.net_timeout
                toast.open()
            } else {
                toast.contentText = PenTr.net_error
                toast.open()
            }
        }
    }

    Timer {
        id: countDownTimer
        interval: 30000
        repeat: false

        onTriggered: {
            stopTransRecord()
        }
    }

    ListView {
        id: listView
        //visible: !flickableRecord.visible
        anchors.fill: parent
        model: dialogueTransManager
        clip: true

        property int playIndex: 0

        delegate: DialogueTransDelegate {
            onStartPlay: {
                if (model.modelData.hasTtsFile) {
                    if (!globalManager.fileExists(
                                model.modelData.playbackPath)) {
                        return
                    }

                    var url = globalManager.toUrl(model.modelData.playbackPath)
                    if (player.playbackState === Audio.PlayingState
                            && player.source === url) {
                        return
                    } else {
                        if (player.playbackState === Audio.PlayingState) {
                            player.stop()
                        }

                        listView.playIndex = index
                        player.source = url
                        player.play()
                    }
                }
            }

            onStartShow: {
                showPopup.text = model.modelData.transText
                showPopup.open()
            }
        }

        //        Component.onCompleted: {
        //            positionViewAtIndex(count - 1, ListView.Beginning)
        //        }
    }

    Rectangle {
        id: flickableRecord
        visible: false
        anchors.fill: parent
        color: AppTheme.currentTheme.color_base_bg_primary

        Flickable {
            width: parent.width
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            contentHeight: txtRecord.textHeight < 320 ? 320 : txtRecord.textHeight
            contentY: txtRecord.textHeight > 250 ? txtRecord.textHeight - 250 : 0
            clip: true

            Rectangle {
                anchors.left: parent.left
                anchors.leftMargin: 6
                anchors.top: parent.top
                anchors.topMargin: 26
                width: 4
                height: 4
                radius: 2
                color: isLeftRecord ? AppTheme.currentTheme.color_red_primary : AppTheme.currentTheme.color_cyan_primary
            }

            AppText {
                id: txtRecord
                anchors.top: parent.top
                anchors.topMargin: 16
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.right: parent.right
                anchors.rightMargin: 12
                wrapMode: TextEdit.Wrap
                font.pixelSize: AppTheme.currentTheme.font_size_cn_20
                font.family: "Gilroy"
                textFormat: Text.RichText
                font.weight: Font.DemiBold
                horizontalAlignment: Text.AlignLeft
                color: isLeftRecord ? AppTheme.currentTheme.color_up_trans_text : AppTheme.currentTheme.color_down_trans_text
            }
        }

        Canvas {
            id: canvas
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

        onVisibleChanged: {
            indicator.visible = !visible
            swipeView.interactive = !visible
        }
    }

    AppVToast {
        id: toast
        autoClose: true

        onVisibleChanged: {
            indicator.visible = !visible
        }
    }
}
