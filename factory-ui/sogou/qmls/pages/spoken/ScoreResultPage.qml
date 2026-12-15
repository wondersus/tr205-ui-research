import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: scoreResultPage
    flickable.contentHeight: repeater.model > 0 ? 192 : 144
    title: PenTr.score_result
    slidePopEnabled: false
    leftBarHidden: true

    Component.onCompleted: {
        var score = sentenceManager.getAverageScore()
        txtScore.text = score
        var modelCount = getScoreText(score)
        repeater.model = modelCount
        sentenceManager.updateCfgSentenceAndFlower(modelCount)
        pingManager.addDubbingScore(configManager.dubbingDifficulty, score)
    }

    function getScoreText(score) {
        var modelCount = 0
        if (score >= 90) {
            modelCount = 5
            txtScoreTips.text = PenTr.score_text_tips1
        } else if (score >= 80 && score < 90) {
            modelCount = 4
            txtScoreTips.text = PenTr.score_text_tips2
        } else if (score >= 70 && score < 80) {
            modelCount = 3
            txtScoreTips.text = PenTr.score_text_tips3
        } else if (score >= 60 && score < 70) {
            modelCount = 2
            txtScoreTips.text = PenTr.score_text_tips4
        } else if (score >= 50 && score < 60) {
            modelCount = 2
            txtScoreTips.text = PenTr.score_text_tips5
        } else if (score >= 40 && score < 50) {
            modelCount = 1
            txtScoreTips.text = PenTr.score_text_tips6
        } else if (score > 0 && score < 40) {
            modelCount = 1
            txtScoreTips.text = PenTr.score_text_tips7
        } else {
            modelCount = 0
            txtScoreTips.text = PenTr.score_text_tips8
        }

        return modelCount
    }

    Row {
        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 2

        AppText {
            id: txtScore
            font.pixelSize: AppTheme.currentTheme.font_size_cn_32
            font.weight: Font.DemiBold
            font.family: "Gilroy"
        }

        AppText {
            anchors.verticalCenter: txtScore.verticalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_cn_28
            font.weight: Font.DemiBold
            text: PenTr.fen
        }
    }

    AppText {
        id: txtScoreTips
        anchors.top: parent.top
        anchors.topMargin: 48
        anchors.horizontalCenter: parent.horizontalCenter
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
    }

    Row {
        visible: repeater.model > 0
        anchors.top: txtScoreTips.bottom
        anchors.topMargin: 12
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 8

        Repeater {
            id: repeater
            AppImageBase {
                source: AppTheme.currentTheme.icon_flower_award
            }
        }
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        spacing: 8

        AppButton {
            width: 140
            height: 48
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            round: true
            backgroundColor: AppTheme.currentTheme.color_cyan_primary
            textColor: AppTheme.currentTheme.color_elevation_bg_low
            text: PenTr.dubbing_once_more

            onClicked: {
                PenSettings.pageStack.pop()
                PenSettings.pageStack.currentItem.resetDubbing()
            }
        }

        AppButton {
            width: 140
            height: 48
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            round: true
            backgroundColor: AppTheme.currentTheme.color_elevation_bg_middle
            textColor: AppTheme.currentTheme.color_gray_contrast_strongest_light
            text: PenTr.exit_dubbing

            onClicked: {
                PenSettings.pageStack.popVideoListPage()
            }
        }
    }
}
