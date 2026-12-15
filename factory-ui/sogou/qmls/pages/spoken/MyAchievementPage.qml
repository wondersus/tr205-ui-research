import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: achievementPage
    title: PenTr.my_achievement
    flickable.contentHeight: 244

    Component.onCompleted: {
        if (globalManager.netAvailable && configManager.userName !== "") {
            spokenManager.summaryDubbingScore()
        }
    }

    AppText {
        anchors {
            top: parent.top
            topMargin: 12
            left: parent.left
            leftMargin: 17
        }

        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        font.weight: Font.DemiBold
        text: PenTr.get_flower
    }

    AppText {
        id: txtFlowerNum
        anchors {
            top: parent.top
            topMargin: 36
            left: parent.left
            leftMargin: 17
        }

        color: AppTheme.currentTheme.color_red_primary
        font.pixelSize: AppTheme.currentTheme.font_size_cn_32
        font.weight: Font.DemiBold
        font.family: "Gilroy"
        text: configManager.allFlower
    }

    AppText {
        anchors {
            verticalCenter: txtFlowerNum.verticalCenter
            left: txtFlowerNum.right
            leftMargin: 2
        }

        color: AppTheme.currentTheme.color_red_primary
        font.pixelSize: AppTheme.currentTheme.font_size_cn_28
        font.weight: Font.DemiBold
        text: PenTr.duo
    }

    AppHLine {
        anchors {
            top: parent.top
            topMargin: 80
            leftMargin: 12
        }
    }

    AppText {
        anchors {
            top: parent.top
            topMargin: 93
            left: parent.left
            leftMargin: 17
        }

        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        font.weight: Font.DemiBold
        text: PenTr.already_dubbing
    }

    AppText {
        id: txtDubbingNum
        anchors {
            top: parent.top
            topMargin: 117
            left: parent.left
            leftMargin: 17
        }

        color: AppTheme.currentTheme.color_cyan_primary
        font.pixelSize: AppTheme.currentTheme.font_size_cn_32
        font.weight: Font.DemiBold
        font.family: "Gilroy"
        text: configManager.allSentence
    }

    AppText {
        anchors {
            verticalCenter: txtDubbingNum.verticalCenter
            left: txtDubbingNum.right
            leftMargin: 2
        }

        color: AppTheme.currentTheme.color_cyan_primary
        font.pixelSize: AppTheme.currentTheme.font_size_cn_28
        font.weight: Font.DemiBold
        text: PenTr.ju
    }

    AppHLine {
        anchors {
            top: parent.top
            topMargin: 161
            leftMargin: 12
        }
    }

    AppText {
        anchors {
            top: parent.top
            topMargin: 174
            left: parent.left
            leftMargin: 17
        }

        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        font.weight: Font.DemiBold
        text: PenTr.contain_words
    }

    AppText {
        id: txtWordNum
        anchors {
            top: parent.top
            topMargin: 196
            left: parent.left
            leftMargin: 17
        }

        color: AppTheme.currentTheme.color_yellow_primary
        font.pixelSize: AppTheme.currentTheme.font_size_cn_32
        font.weight: Font.DemiBold
        font.family: "Gilroy"
        text: configManager.allSentence * 2
    }

    AppText {
        anchors {
            verticalCenter: txtWordNum.verticalCenter
            left: txtWordNum.right
            leftMargin: 2
        }

        color: AppTheme.currentTheme.color_yellow_primary
        font.pixelSize: AppTheme.currentTheme.font_size_cn_28
        font.weight: Font.DemiBold
        text: PenTr.ge
    }
}
