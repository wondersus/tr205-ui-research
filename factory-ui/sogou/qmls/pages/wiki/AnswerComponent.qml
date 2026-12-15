import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../translator"

Loader {
    anchors.fill: parent
    sourceComponent: loadComponent()

    property string queryText: ""
    property string intention: ""
    property var answer

    function loadComponent() {
        if (answer === undefined) {
            return
        }

        if (intention === "CHAT") {
            return chatComp
        } else if (intention === "WEATHER" && answer.hasOwnProperty(
                       'current_temperature')) {
            return weatherComp
        } else {
            return commonComp
        }
    }

    Component {
        id: commonComp

        Flickable {
            anchors.fill: parent
            contentHeight: txtQuestion.height + card.contentHeight
                           + (txtSogouWiki.visible ? 76 : 48)
            clip: true

            AppText {
                id: txtQuestion
                anchors {
                    top: parent.top
                    topMargin: 8
                    left: parent.left
                    leftMargin: 12
                    right: parent.right
                    rightMargin: 12
                }

                wrapMode: Text.Wrap
                horizontalAlignment: Text.AlignLeft
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                text: queryText
            }

            AppCard {
                id: card
                width: 316
                anchors.top: txtQuestion.bottom
                anchors.topMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter
                backgroundColor: AppTheme.currentTheme.color_elevation_bg_low

                AppText {
                    id: txtAnswer
                    width: 296
                    wrapMode: Text.Wrap
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                    horizontalAlignment: Text.AlignLeft
                    font.weight: Font.DemiBold
                    text: answer ? answer.answer_text : ""
                }
            }

            AppText {
                id: txtSogouWiki
                visible: intention === "ENCYCLOPEDIA"
                anchors {
                    top: card.bottom
                    topMargin: 8
                    left: parent.left
                    leftMargin: 12
                    bottom: parent.bottom
                    bottomMargin: 16
                }

                horizontalAlignment: Text.AlignLeft
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                text: PenTr.sogou_wiki
            }
        }
    }

    Component {
        id: weatherComp

        Flickable {
            anchors.fill: parent
            contentHeight: txtQuestion.height + card.contentHeight + 112
            clip: true

            AppText {
                id: txtQuestion
                anchors {
                    top: parent.top
                    topMargin: 8
                    left: parent.left
                    leftMargin: 12
                    right: parent.right
                    rightMargin: 12
                }

                wrapMode: Text.Wrap
                horizontalAlignment: Text.AlignLeft
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                text: queryText
            }

            AppCard {
                id: card
                width: 316
                height: 86
                anchors.top: txtQuestion.bottom
                anchors.topMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter
                backgroundColor: AppTheme.currentTheme.color_elevation_bg_low

                AppText {
                    id: txtCurrentTemperature
                    visible: answer && answer.current_temperature !== ""
                             && answer.corresponding_date === "今天"
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_32
                    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                    horizontalAlignment: Text.AlignLeft
                    font.weight: Font.DemiBold
                    font.family: "Gilroy"
                    text: answer ? answer.current_temperature + "°" : ""
                }

                AppText {
                    id: txtWeatherDescription
                    visible: txtCurrentTemperature.visible
                    anchors.left: txtCurrentTemperature.right
                    anchors.leftMargin: 6
                    anchors.verticalCenter: txtCurrentTemperature.verticalCenter
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                    horizontalAlignment: Text.AlignLeft
                    font.weight: Font.DemiBold
                    text: answer ? answer.weather_description : ""
                }

                AppText {
                    id: txtWeatherDescription1
                    visible: !txtCurrentTemperature.visible
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_28
                    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                    horizontalAlignment: Text.AlignLeft
                    font.weight: Font.DemiBold
                    text: answer ? answer.weather_description : ""
                }

                AppText {
                    id: txtAnswerText
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignBottom
                    font.weight: Font.DemiBold
                    text: answer ? PenTr.getWeatherDetail(
                                       answer.min_temperature,
                                       answer.max_temperature,
                                       answer.air_quality_index_grade) : ""
                }

                //                AppImageBase {
                //                    id: imgWeather
                //                    anchors.right: parent.right
                //                    anchors.verticalCenter: parent.verticalCenter
                //                    source: answer ? answer.weather_icon_url : ""
                //                    sourceSize: Qt.size(64, 64)
                //                }
            }
        }
    }

    Component {
        id: chatComp

        Flickable {
            anchors.fill: parent
            contentHeight: txtQuestion.height + txtAnswerText.textHeight + 48
            clip: true

            AppText {
                id: txtQuestion
                anchors {
                    top: parent.top
                    topMargin: 8
                    left: parent.left
                    leftMargin: 12
                    right: parent.right
                    rightMargin: 12
                }

                wrapMode: Text.Wrap
                horizontalAlignment: Text.AlignLeft
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                text: queryText
            }

            AppHLine {
                id: hLine
                anchors.top: txtQuestion.bottom
                anchors.topMargin: 8
                anchors.leftMargin: 12
                anchors.rightMargin: 12
                color: AppTheme.currentTheme.color_elevation_bg_low
            }

            AppText {
                id: txtAnswerText
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.top: hLine.bottom
                anchors.topMargin: 8
                width: 296
                wrapMode: Text.Wrap
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                horizontalAlignment: Text.AlignLeft
                font.weight: Font.DemiBold
                text: answer ? answer.answer_text : ""
            }
        }
    }
}
