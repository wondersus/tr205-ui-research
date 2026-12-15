import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../components"

import com.sogou.PingDefine 1.0

AppButton {
    id: playBtn
    width: 90
    height: 48
    radius: 24

    property string playContent: ""
    property bool isAutoPlay: false
    property bool isEnTTSLang: true

    VoiceIcon {
        id: voiceIcon
        anchors.centerIn: parent
        isWhiteIcon: false
        running: ttsManager.playContent === playContent &&
                 (ttsManager.isInSynthesis || ttsManager.isPlaying)
    }

    backgroundColor: AppTheme.currentTheme.color_cyan_secondary

    onClicked: {
        if (playContent != "") {
            if (voiceIcon.running) {
                ttsManager.cancel()
            } else {
                ttsManager.play(playContent,
                                isEnTTSLang ? "en-US" : "zh-cmn-Hans-CN")
                pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_PLAY_TTS)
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
