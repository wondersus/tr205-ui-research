import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: exportWordPage
    title: PenTr.select_export_book

    Column {
        id: columnList
        anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.top
            topMargin: 6
        }
        spacing: 4

        SimpleRow {
            iconVisable: false
            title: PenTr.new_words_notebook_english

            onClicked: {
                if (enWordsManager.getUserWordsNum() > 0) {
                    exportWordsPopup.isEnWordsBook = true
                    exportWordsPopup.open()
                } else {
                    toast.contentText = PenTr.export_en_words_empty
                    toast.open()
                }
            }
        }

        SimpleRow {
            iconVisable: false
            title: PenTr.new_words_notebook_chinese

            onClicked: {
                if (zhWordsManager.getUserWordsNum() > 0) {
                    exportWordsPopup.isEnWordsBook = false
                    exportWordsPopup.open()
                } else {
                    toast.contentText = PenTr.export_zh_words_empty
                    toast.open()
                }
            }
        }
    }

    SelectExportWordsPopup {
        id: exportWordsPopup
    }

    AppToast {
        id: toast
        autoClose: true
    }
}
