import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../components"

import com.sogou.PingDefine 1.0

AppButton {
    id: favorBtn
    width: 24
    height: 24
    outPressed: interMouse.pressed

    property string playContent: ""
    property bool isEnTTSLang: true
    property bool isAutoPlay: false
    property bool isExampleTTS: false

    VoiceIcon {
        id: voiceIcon
        anchors.centerIn: parent
        isWhiteIcon: false
        running: ttsManager.playContent === playContent &&
                 (ttsManager.isInSynthesis || ttsManager.isPlaying)
    }

    backgroundColor: "transparent"

    MouseArea {
        id: interMouse
        anchors.fill: parent
        anchors.margins: -4

        onClicked: {
            if (playContent != "") {
                if (voiceIcon.running) {
                    ttsManager.cancel()
                } else {
                    ttsManager.play(playContent,
                                    isEnTTSLang ? "en-US" : "zh-cmn-Hans-CN")
                    if (isExampleTTS) {
                        pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_PLAY_EXAMPLE_TTS)
                    } else {
                        pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_PLAY_TTS)
                    }
                }
            }
        }
    }

    onPlayContentChanged: {
        if (playContent != "" && isAutoPlay) {
            ttsManager.play(playContent,
                            isEnTTSLang ? "en-US" : "zh-cmn-Hans-CN")
        }
    }

    Component.onDestruction: {
        ttsManager.cancel()
    }
}
