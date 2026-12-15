import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: chineseBookPage
    title: PenTr.new_words_notebook_chinese

    Connections {
        target: zhWordsManager
        ignoreUnknownSignals: true

        onIsSyncChanged: {
            //chineseBookPage.enabled = !isSync
            chineseBookPage.title = isSync ? PenTr.synchronizing : PenTr.new_words_notebook_chinese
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
        text: PenTr.no_chinese_words
    }

    BookListView {
        id: listView
        anchors.fill: parent
        model: zhWordsManager
        isEnWordsBook: false
    }

    Component.onCompleted: {
        zhWordsManager.initList()
    }

    Component.onDestruction: {
        zhWordsManager.wipeData()
    }
}
