import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"
import "../../files/waveHelper.js" as WaveHelper

Rectangle {
    color: AppTheme.currentTheme.color_base_bg_primary

    property var waver: null
    property bool inited: false
    property int currentIndex: -1

    onInitedChanged: {
        if (inited) {
            waver.start()
            waver.setNoise(0.1)
        }
    }

    function initPage(index, text) {
        txtSpeak.text = text
        currentIndex = index
        startRecord(text)
    }

    function startRecord(text) {
        console.log("startRecord")
        delayTimer.restart()
        onlineSeManager.start(currentIndex, text)
        timer.start()
        pingManager.pingClickEvent(PingDefine.PING_EVENT_DUBBING_SUB_DUBBING)
    }

    function stopRecord() {
        console.log("stopRecord")

        if (delayTimer.running) {
            console.log("stop dubbing record too fast, cancel stop")
            return
        }

        isLoading = true
        timer.stop()
        onlineSeManager.stop()
        pingManager.pingClickEvent(
                    PingDefine.PING_EVENT_DUBBING_SUB_DUBBING_FINISH)
    }

    Timer {
        id: delayTimer
        repeat: false
        interval: 500
    }

    Connections {
        target: recorderManager
        ignoreUnknownSignals: true

        onRecordSplChanged: {
            if (waver) {
                waver.setNoise(spl)
            }
        }
    }

    Connections {
        target: onlineSeManager
        ignoreUnknownSignals: true

        onCallbackResult: {
            isLoading = false
            sentenceManager.updateResult(currentIndex, score, sentence)
            loader.active = false

            if (hasErrorWorld) {
                toast.contentText = PenTr.error_words_tips
                toast.open()
            }
        }

        onReadRspEOF: {
            isLoading = false
            timer.stop()
            onlineSeManager.stop()

            loader.active = false
            toast.contentText = PenTr.error_server_tips
            toast.open()
        }
    }

    Timer {
        id: timer
        interval: 10 * 1000
        repeat: false

        onTriggered: {
            stopRecord()
        }
    }

    Item {
        anchors.fill: parent
        anchors.bottomMargin: 32

        AppText {
            id: txtSpeak
            width: 296
            anchors.centerIn: parent

            font.pixelSize: AppTheme.currentTheme.font_size_cn_22
            font.weight: Font.DemiBold
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
            wrapMode: Text.Wrap
        }
    }

    Row {
        visible: isLoading
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 4

        AppRotationImage {
            id: imgLoading
            source: AppTheme.currentTheme.icon_loading
            sourceSize: Qt.size(20, 20)
        }

        AppText {
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_cn_16
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            text: PenTr.scoring
        }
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
        }
    }
}
