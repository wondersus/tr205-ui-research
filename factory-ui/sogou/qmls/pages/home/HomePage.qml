import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: homePage
    title: globalManager.curTime
    leftBarHidden: true
    slidePopEnabled: false

    SwipeView {
        id: swipeView
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        clip: true

        Rectangle {
            color: AppTheme.currentTheme.color_base_bg_primary

            Row {
                anchors.top: parent.top
                anchors.topMargin: 20
                anchors.left: parent.left
                anchors.leftMargin: 8
                spacing: 8

                HomeButton {
                    text: PenTr.dictionary
                    source: AppTheme.currentTheme.icon_search_dictionary

                    onClicked: {
                        PenSettings.pageStack.pushPage(
                                    PenSettings.page_dictionary_main)
                    }
                }

                HomeButton {
                    text: PenTr.spoken
                    source: AppTheme.currentTheme.icon_practice_spoken_english

                    onClicked: {
                        PenSettings.pageStack.pushPage(
                                    PenSettings.page_practice_spoken)
                    }
                }

                HomeButton {
                    text: PenTr.word_book
                    source: AppTheme.currentTheme.icon_new_words_notebook
                    onClicked: {
                        PenSettings.pageStack.pushPage(
                                    PenSettings.page_new_words_book)
                    }
                }
            }
        }

        Rectangle {
            color: AppTheme.currentTheme.color_base_bg_primary

            Row {
                anchors.top: parent.top
                anchors.topMargin: 20
                anchors.left: parent.left
                anchors.leftMargin: 8
                spacing: 8

                HomeButton {
                    text: PenTr.history
                    source: AppTheme.currentTheme.icon_search_history
                    onClicked: {
                        PenSettings.pageStack.pushPage(PenSettings.page_history)
                    }
                }
                HomeButton {
                    text: PenTr.translation
                    source: AppTheme.currentTheme.icon_translate_voice

                    onClicked: {
                        PenSettings.pageStack.pushPage(
                                    PenSettings.page_dialogue_trans)
                    }
                }

                HomeButton {
                    text: PenTr.record
                    source: AppTheme.currentTheme.icon_record_key_point
                    onClicked: {
                        PenSettings.pageStack.pushPage(
                                    PenSettings.page_record_list)
                    }
                }
            }
        }

        Rectangle {
            color: AppTheme.currentTheme.color_base_bg_primary

            Row {
                anchors.top: parent.top
                anchors.topMargin: 20
                anchors.left: parent.left
                anchors.leftMargin: 8
                spacing: 8

                HomeButton {
                    text: PenTr.ask_wiki
                    source: AppTheme.currentTheme.icon_ask_encyclopedia
                    onClicked: {
                        PenSettings.pageStack.pushPage(
                                    PenSettings.page_ask_wiki)
                    }
                }
                HomeButton {
                    text: PenTr.settings
                    source: AppTheme.currentTheme.icon_setting

                    Rectangle {
                        width: 12
                        height: 12
                        radius: 6
                        anchors.top: parent.top
                        anchors.topMargin: 4
                        anchors.right: parent.right
                        anchors.rightMargin: 4
                        color: AppTheme.currentTheme.color_red_primary
                        visible: !updateManager.isLatestVersion
                    }

                    onClicked: {
                        PenSettings.pageStack.pushPage(
                                    PenSettings.page_sys_settings)
                    }
                }
            }
        }
    }

    AppPageIndicator {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter

        count: swipeView.count
        currentIndex: swipeView.currentIndex
    }

    AppText {
        visible: PenSettings.isSampleMachine
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_64
        font.weight: Font.DemiBold
        color: AppTheme.currentTheme.color_red_primary
        text: PenTr.sample_machine
        opacity: 0.5
    }
}
