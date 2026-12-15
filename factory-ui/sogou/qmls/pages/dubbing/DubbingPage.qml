import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

import "../../files/waveHelper.js" as WaveHelper

AppPage {
    id: dubbingPage
    titleFont.family: "Gilroy"
    title: word

    property var waver: null
    property bool inited: false
    property bool isRecording: false
    property bool receiveSeResult: false
    textScanEnabled: !isRecording

    property string word: ""
    property string phonetic: ""

    property bool canRecord: true

    function startRecord() {
        if (!canRecord) {
            return
        }

        console.log("startRecord")
        delayTimer.restart()
        offlineSeManager.start(word)

        scoreRow.visible = false
        rowButtons.visible = false
        isRecording = true
        canRecord = false
        controlTimer.start()
    }

    function stopRecord() {
        console.log("stopRecord")
        if (!isRecording) {
            return
        }

        if (delayTimer.running) {
            console.log("stop operation too fast, cancel stop")
            return
        }

        controlTimer.stop()

        offlineSeManager.stop()
        receiveSeResult = true
        isRecording = false
        loadingRow.visible = true
    }

    function reset() {}

    function mapScoreToStars(score) {
        var star = 1

        if (score <= 30) {
            star = 1
        } else if (score <= 50) {
            star = 2
        } else if (score <= 70) {
            star = 3
        } else if (score <= 85) {
            star = 4
        } else if (score <= 100) {
            star = 5
        } else {
            console("wrong score: " + score)
        }

        return star
    }

    Timer {
        id: delayTimer
        repeat: false
        interval: 500
    }

    Timer {
        id: controlTimer
        repeat: false
        interval: 5000

        onTriggered: {
            stopRecord()
        }
    }

    onInitedChanged: {
        if (inited) {
            waver.start()
            waver.setNoise(0.1)
        }
    }

    Connections {
        target: recorderManager
        ignoreUnknownSignals: true

        onNetworkError: {
            reset()
        }

        onRecordSplChanged: {
            if (waver) {
                waver.setNoise(spl)
            }
        }
    }

    Connections {
        target: offlineSeManager
        ignoreUnknownSignals: true

        onReceiveSeResult: {
            if (!receiveSeResult) {
                return
            }

            scoreItem.model = mapScoreToStars(score)
            scoreRow.visible = true

            canRecord = true
            player.source = offlineSeManager.getAudioPath()
            rowButtons.visible = true
            loadingRow.visible = false
        }
    }

    MediaPlayer {
        id: player
    }

    Flickable {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: (txtWord.lineCount > 1 && scoreRow.visible) ? 160 : 142
        clip: true

        AppText {
            id: txtWord
            width: 296
            anchors.top: parent.top
            anchors.topMargin: lineCount == 1 ? 13 : 5
            anchors.horizontalCenter: parent.horizontalCenter
            font.family: "Gilroy Bold"
            wrapMode: Text.Wrap
            font.pixelSize: AppTheme.currentTheme.font_size_en_24
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
            text: word
        }

        Row {
            id: scoreRow
            visible: false
            anchors.top: txtWord.bottom
            anchors.topMargin: 4
            anchors.horizontalCenter: parent.horizontalCenter
            Repeater {
                id: scoreItem
                model: 5
                delegate: Item {
                    width: 36
                    height: 28
                    Image {
                        width: 28
                        height: 28
                        anchors.centerIn: parent
                        source: "qrc:/sogou/images/ic_golden_stars.png"
                    }
                }
            }
        }

        MouseArea {
            visible: isRecording
            anchors.fill: parent
            onClicked: stopRecord()
        }

        Row {
            id: rowButtons
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 8
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 8

            VoiceButtonEx {
                id: ttsBtn
                enabled: player.playbackState != MediaPlayer.PlayingState
                source: AppTheme.currentTheme.icon_volume_off_white
                sourceDisabled: AppTheme.currentTheme.icon_volume_off_white
                onClicked: {
                    player.stop()
                    ttsManager.play(word, "en-US")
                }
                running: ttsManager.playContent === word
                         && (ttsManager.isInSynthesis || ttsManager.isPlaying)
            }

            AppIconButtonEx {
                color: AppTheme.currentTheme.color_yellow_secondary
                source: AppTheme.currentTheme.icon_listen_and_read
                sourceDisabled: AppTheme.currentTheme.icon_listen_and_read_disable
                onClicked: {
                    ttsManager.cancel()
                    player.stop()
                    startRecord()
                }
                enabled: !ttsBtn.running
                         && player.playbackState != MediaPlayer.PlayingState
            }

            AppIconButtonEx {
                enabled: player.source != "" && !ttsBtn.running
                source: AppTheme.currentTheme.icon_record_of_mine
                sourceDisabled: AppTheme.currentTheme.icon_record_of_mine_disable
                onClicked: {
                    ttsManager.cancel()
                    player.play()
                }
            }
        }
    }

    Canvas {
        id: canvas
        visible: isRecording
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

    Row {
        id: loadingRow
        visible: false
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 4

        AppRotationImage {
            id: imgLoading
            anchors.verticalCenter: parent.verticalCenter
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

    AppToast {
        id: toast
        autoClose: true
        contentText: PenTr.finish_record_tips /*PenTr.error_words_tips*/
    }

    Component.onDestruction: {
        if (isRecording) {
            offlineSeManager.stop()
        }
    }
}
