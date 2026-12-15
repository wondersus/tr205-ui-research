import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.8
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../translator"
import "../../settings"

Loader {
    id: loader
    sourceComponent: loadComponent()

    property bool isFinished: modelData.isFinished
    onIsFinishedChanged: {
        if (isFinished) {
            loader.sourceComponent = scoreComp
        } else {
            loader.sourceComponent = contentComp
        }
    }

    function loadComponent() {
        if (swipeView.currentIndex === sentenceManager.itemCount - 1) {
            return otherComp
        } else {
            return contentComp
        }
    }

    Component {
        id: contentComp

        Flickable {
            id: control
            contentHeight: txtEnglish.textHeight + txtChinese.textHeight + 88
            clip: true

            AppText {
                id: txtEnglish
                width: 296
                anchors.top: parent.top
                anchors.topMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_22
                font.weight: Font.DemiBold
                font.family: "Gilroy"
                wrapMode: Text.Wrap
                text: modelData.english
            }

            AppText {
                id: txtChinese
                width: 296
                anchors.top: txtEnglish.bottom
                anchors.topMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                font.weight: Font.DemiBold
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                wrapMode: Text.Wrap
                text: modelData.chinese
            }

            Row {
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 12
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 8

                VoiceButtonEx {
                    running: globalManager.toUrl(
                                 spokenManager.videoUrl) == player.source
                             && player.playbackState === Audio.PlayingState
                    source: AppTheme.currentTheme.icon_volume_off_white
                    sourceDisabled: AppTheme.currentTheme.icon_volume_off_white
                    onClicked: {
                        control.contentY = 0
                        playSentence(modelData.start, modelData.end)
                    }
                }

                AppIconButtonEx {
                    enabled: player.playbackState !== Audio.PlayingState
                    color: AppTheme.currentTheme.color_yellow_secondary
                    source: AppTheme.currentTheme.icon_listen_and_read
                    sourceDisabled: AppTheme.currentTheme.icon_listen_and_read_disable
                    onClicked: {
                        startDubbing(modelData.english)
                    }
                }

                AppIconButtonEx {
                    enabled: modelData.playbackPath !== ""
                             && player.playbackState !== MediaPlayer.PlayingState
                    source: AppTheme.currentTheme.icon_record_of_mine
                    sourceDisabled: AppTheme.currentTheme.icon_record_of_mine_disable
                    onClicked: {
                        playOwnAudio(modelData.playbackPath)
                    }
                }
            }
        }
    }

    Component {
        id: scoreComp

        Flickable {
            id: control
            contentHeight: txtEnglishTag.textHeight + rowScore.height + 88
            clip: true

            AppText {
                id: txtEnglishTag
                width: 296
                anchors.top: parent.top
                anchors.topMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter
                color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                font.weight: Font.DemiBold
                font.family: "Gilroy"
                wrapMode: Text.Wrap
                textFormat: Text.RichText
                text: modelData.result === "" ? "<span style='color:%1'>%2</span>".arg(
                                                    "#FF477E").arg(
                                                    modelData.english) : modelData.result
            }

            Row {
                id: rowScore
                anchors.top: txtEnglishTag.bottom
                anchors.topMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 2

                AppText {
                    id: txtScore
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_22
                    font.weight: Font.DemiBold
                    font.family: "Gilroy"
                    text: modelData.score
                    color: AppTheme.currentTheme.color_red_primary
                }

                AppText {
                    anchors.verticalCenter: txtScore.verticalCenter
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                    font.weight: Font.DemiBold
                    text: PenTr.fen
                    color: AppTheme.currentTheme.color_red_primary
                }
            }

            Row {
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 12
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 8

                VoiceButtonEx {
                    running: globalManager.toUrl(
                                 spokenManager.videoUrl) == player.source
                             && player.playbackState === Audio.PlayingState
                    source: AppTheme.currentTheme.icon_volume_off_white
                    sourceDisabled: AppTheme.currentTheme.icon_volume_off_white
                    onClicked: {
                        control.contentY = 0
                        playSentence(modelData.start, modelData.end)
                    }
                }

                AppIconButtonEx {
                    enabled: player.playbackState !== MediaPlayer.PlayingState
                    color: AppTheme.currentTheme.color_yellow_secondary
                    source: AppTheme.currentTheme.icon_listen_and_read
                    sourceDisabled: AppTheme.currentTheme.icon_listen_and_read_disable
                    onClicked: {
                        startDubbing(modelData.english)
                    }
                }

                AppIconButtonEx {
                    enabled: modelData.playbackPath !== ""
                             && player.playbackState !== MediaPlayer.PlayingState
                    source: AppTheme.currentTheme.icon_record_of_mine
                    sourceDisabled: AppTheme.currentTheme.icon_record_of_mine_disable
                    onClicked: {
                        playOwnAudio(modelData.playbackPath)
                    }
                }
            }
        }
    }

    Component {
        id: otherComp

        Item {
            anchors.fill: parent

            ButtonSecondary {
                id: btnHandPaper
                width: 160
                anchors.top: parent.top
                anchors.topMargin: 32
                anchors.horizontalCenter: parent.horizontalCenter
                backgroundColor: AppTheme.currentTheme.color_yellow_secondary
                textColor: AppTheme.currentTheme.color_yellow_primary
                text: PenTr.hand_paper

                onClicked: {
                    PenSettings.pageStack.pushPage(
                                PenSettings.page_score_result)
                    pingManager.pingClickEvent(
                                PingDefine.PING_EVENT_DUBBING_FINISH)
                }
            }

            AppText {
                anchors.top: btnHandPaper.bottom
                anchors.topMargin: 12
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                font.weight: Font.DemiBold
                text: PenTr.hand_paper_tips
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            }
        }
    }
}
