import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: newWordsBookPage
    title: PenTr.word_book
    flickable.contentHeight: 262

    property bool isNewWordsBookPage: true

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
            iconSource: AppTheme.currentTheme.icon_new_words_notebook_english
            title: PenTr.new_words_notebook_english

            onClicked: PenSettings.pageStack.pushPage(
                           PenSettings.page_english_book)
        }

        SimpleRow {
            iconVisable: true
            iconSource: AppTheme.currentTheme.icon_new_words_notebook_chinese
            title: PenTr.new_words_notebook_chinese

            onClicked: PenSettings.pageStack.pushPage(
                           PenSettings.page_chinese_book)
        }

        Item {
            width: parent.width
            height: 4
        }

        SimpleRow {
            iconVisable: true
            iconSource: AppTheme.currentTheme.icon_export_new_words_notebook
            title: PenTr.export_new_words_notebook

            onClicked: PenSettings.pageStack.pushPage(
                           PenSettings.page_export_word)
        }

        SimpleRow {
            iconVisable: true
            iconSource: AppTheme.currentTheme.icon_export_new_words_notebook_help
            title: PenTr.export_new_words_notebook_help
            maxWidth: 200

            onClicked: PenSettings.pageStack.pushPage(
                           PenSettings.page_export_word_help)
        }
    }
}
