import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: spokenPage
    title: PenTr.spoken
    flickable.contentHeight: 238

    function getDifficultyText() {
        switch (configManager.dubbingDifficulty) {
        case 0:
            return PenTr.primary_rank
        case 1:
            return PenTr.middle_rank
        case 2:
            return PenTr.high_rank
        }
    }
    Component.onCompleted: {
        rowDifficulty.statusText = Qt.binding(function () {
            return getDifficultyText()
        })
    }

    Column {
        id: columnList
        anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.top
            topMargin: 6
        }
        spacing: 4

        SimpleRow {
            iconVisable: true
            iconSource: AppTheme.currentTheme.icon_daily_interesting_dubbing
            title: PenTr.daily_interesting_dubbing

            onClicked: {
                if (!globalManager.netAvailable) {
                    connectNetconfirm.open()
                    return
                }

                PenSettings.pageStack.pushPage(PenSettings.page_video_list)
            }
        }

        SimpleRow {
            iconVisable: true
            iconSource: AppTheme.currentTheme.icon_my_achievement
            title: PenTr.my_achievement

            onClicked: PenSettings.pageStack.pushPage(
                           PenSettings.page_my_achievement)
        }

        SimpleRow {
            id: rowDifficulty
            iconVisable: true
            iconSource: AppTheme.currentTheme.icon_learning_difficulty
            title: PenTr.dubbing_difficulty
            statusVisable: true

            onClicked: PenSettings.pageStack.pushPage(
                           PenSettings.page_dubbing_difficulty)
        }

        AppText {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 296
            text: PenTr.dubbing_disclaimer
            wrapMode: Text.Wrap
            font.pixelSize: AppTheme.currentTheme.font_size_cn_14
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            lineHeight: 0.8
        }
    }

    DubbingDifficultyPopup {
        visible: configManager.isDubbingNeedGuide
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

    Component.onDestruction: {
        sentenceManager.wipeData()
    }
}
