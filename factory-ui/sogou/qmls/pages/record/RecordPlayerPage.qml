import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9
import com.sogou.TypeDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: recordPage
    title: recordListManager.titleName

    property alias source: player.source
    property string playbackPath: ""

    Component.onDestruction: {
        player.stop()
        globalManager.isAudioPlaying = false
    }

    Connections {
        target: PenSettings.pageStack
        ignoreUnknownSignals: true

        onDepthChanged: {
            player.stop()
            globalManager.isAudioPlaying = false
        }
    }

    Audio {
        id: player
        notifyInterval: 100

        onPositionChanged: {
            if (position > 0) {
                var spl = recordListManager.getSplDataByPosition(
                            Math.round(position / 100))
                splComp.addSplData(spl)
            }
        }

        onPlaybackStateChanged: {
            if (playbackState === Audio.PlayingState) {
                globalManager.isAudioPlaying = true
            } else {
                globalManager.isAudioPlaying = false
            }
        }

        onStopped: {
            splComp.resetSplData()
            globalManager.isAudioPlaying = false
        }
    }

    RecordSplComponent {
        id: splComp
        anchors.top: parent.top
        height: 52
        shaderVisable: false
        lineHeight: 32
        bottomPadding: 8
    }

    PlayerProgressBar {
        id: progress
        width: 320
        height: 100
        topPadding: 60
        leftPadding: 3
        rightPadding: 3
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 70
        anchors.horizontalCenter: parent.horizontalCenter
        to: player.duration
        value: player.position

        onValueChanged: {
            if (progress.pressed) {
                if (player.playbackState === Audio.StoppedState)
                    player.play()

                splComp.resetSplData()
                player.seek(value)
            }
        }
    }

    PlayerButton {
        id: btnControl
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        isPlay: player.playbackState === Audio.PlayingState

        onClicked: {
            if (player.playbackState === Audio.StoppedState) {
                if (playbackPath !== "") {
                    player.source = globalManager.toUrl(playbackPath)
                }

                console.log("player.source----------------------->",
                            player.source)
                player.play()
            } else {
                if (player.playbackState === Audio.PlayingState) {
                    player.pause()
                } else {
                    player.play()
                }
            }
        }
    }

    DeleteButtonEx {
        id: btnDelete
        anchors.right: parent.right
        anchors.rightMargin: 52
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        onClicked: confirm.open()
    }

    AppText {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 70
        anchors.left: parent.left
        anchors.leftMargin: 12
        text: PenSettings.formatTimeHMS(player.position)
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_12
    }

    AppText {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 70
        anchors.right: parent.right
        anchors.rightMargin: 12
        text: PenSettings.formatTimeHMS(player.duration)
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_12
    }

    ConfirmPopup {
        id: confirm
        btnText: PenTr.delete_
        btnColor: AppTheme.currentTheme.color_base_bg_primary
        btnBgColor: AppTheme.currentTheme.color_red_primary
        contentText: PenTr.delete_record_warning

        onClicked: {
            player.stop()
            recordListManager.deleteRecordListItem(
                        recordListManager.currentIndex)
            PenSettings.pageStack.pop()
        }
    }
}
