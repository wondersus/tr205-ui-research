import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: sentenceListPage
    title: 1 + "/" + (sentenceManager.itemCount - 1)
    slidePopEnabled: !loader.active
    backNavEnabled: !loader.active

    property bool isLoading: false

    Audio {
        id: player
        autoLoad: true
        notifyInterval: 100
    }

    SwipeView {
        id: swipeView
        anchors.fill: parent
        anchors.topMargin: 2
        currentIndex: 0

        background: Rectangle {
            color: AppTheme.currentTheme.color_base_bg_primary
        }

        Repeater {
            model: sentenceManager
            delegate: SentenceDelegate {}
        }

        onCurrentIndexChanged: {
            if (currentIndex < sentenceManager.itemCount - 1) {
                sentenceListPage.title = currentIndex + 1 + "/" + (sentenceManager.itemCount - 1)
            } else {
                sentenceListPage.title = PenTr.study_finish
            }
        }
    }

    SentencePageIndicator {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter

        count: swipeView.count
        currentIndex: swipeView.currentIndex
    }

    Loader {
        id: loader
        active: false
        anchors.fill: parent
        anchors.topMargin: 2
        sourceComponent: dubbingComp
    }

    Component {
        id: dubbingComp
        DubbingComp {}
    }

    // 根据开始和结束时间播放句子
    function playSentence(startTime, endTime) {
        if (player.playbackState === Audio.PlayingState) {
            player.pause()
            stopTimer.stop()
        } else {
            player.source = globalManager.toUrl(spokenManager.videoUrl)
            player.seek(startTime)
            player.play()
            stopTimer.endTime = endTime
            stopTimer.start()
        }
    }

    function playOwnAudio(playbackPath) {
        player.source = playbackPath
        player.play()
    }

    function resetDubbing() {
        swipeView.currentIndex = 0
        sentenceManager.resetResult()
    }

    Timer {
        id: stopTimer
        repeat: true
        interval: 100

        property int endTime: 0

        onTriggered: {
            if (player.playbackRate == MediaPlayer.PlayingState) {
                if (player.position > endTime + 200) {
                    player.pause()
                    stopTimer.stop()
                }
            }
        }
    }

    // 开始配音
    function startDubbing(text) {
        if (!globalManager.netAvailable) {
            connectNetconfirm.open()
            return
        }

        loader.active = true
        loader.item.initPage(swipeView.currentIndex, text)
    }

    AppToast {
        id: toast
        contentText: PenTr.error_words_tips
        autoClose: true
    }

    ConfirmPopup {
        id: connectNetconfirm
        btnText: PenTr.connect_wlan
        contentText: PenTr.dubbing_net_error
        btnColor: AppTheme.currentTheme.color_cyan_primary
        btnBgColor: AppTheme.currentTheme.color_cyan_secondary

        onClicked: {
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_wifi_settings)
        }
    }
}
