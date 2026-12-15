import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: englishBookPage
    title: PenTr.new_words_notebook_english

    Connections {
        target: enWordsManager
        ignoreUnknownSignals: true

        onIsSyncChanged: {
            //englishBookPage.enabled = !isSync
            englishBookPage.title = isSync ? PenTr.synchronizing : PenTr.new_words_notebook_english
        }

        onInitFinished: {
            txtEmptyTips.visible = Qt.binding(function () {
                return listView.count === 0
            })
        }
    }

    AppText {
        id: txtEmptyTips
        visible: false
        anchors.top: parent.top
        anchors.topMargin: 47
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        font.weight: Font.DemiBold
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: PenTr.no_english_words
    }

    BookListView {
        id: listView
        anchors.fill: parent
        model: enWordsManager
        isEnWordsBook: true
    }

    Component.onCompleted: {
        enWordsManager.initList()
    }

    Component.onDestruction: {
        enWordsManager.wipeData()
    }
}
