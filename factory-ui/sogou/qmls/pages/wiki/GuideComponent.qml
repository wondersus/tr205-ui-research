import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../translator"

Flickable {
    id: flickable
    width: AppTheme.currentTheme.var_screen_width
    contentHeight: column.height + 16
    clip: true

    property bool isLoading: false

    Component.onCompleted: {
        parsePresetQuestions()
    }

    Connections {
        target: wikiManager
        ignoreUnknownSignals: true

        onPresetQuestionsChanged: {
            parsePresetQuestions()
        }
    }

    function parsePresetQuestions() {
        if (wikiManager.presetQuestions === "") {
            return
        }

        var questions = []
        var presetQuestions = JSON.parse(wikiManager.presetQuestions)
        for (var i = 0; i < presetQuestions.length; i++) {
            questions.push(presetQuestions[i].text)
        }

        repeater.model = questions
    }

    Column {
        id: column
        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 8

        AppText {
            anchors.horizontalCenter: parent.horizontalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_cn_16
            text: PenTr.wiki_guide_line
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        }

        Repeater {
            id: repeater
            AppText {
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                text: modelData
                color: index % 2 === 0 ? AppTheme.currentTheme.color_gray_contrast_strongest_light : AppTheme.currentTheme.color_gray_contrast_strong_dark
                font.weight: Font.DemiBold
            }
        }
    }
}
