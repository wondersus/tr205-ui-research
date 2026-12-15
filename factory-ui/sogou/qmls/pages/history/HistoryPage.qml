import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: historyPage
    title: PenTr.history

    AppText {
        visible: !listView.visible
        anchors.top: parent.top
        anchors.topMargin: 47
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        font.weight: Font.DemiBold
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: PenTr.no_history
    }

    HistoryListView {
        id: listView
        visible: listView.count
        anchors.fill: parent
        model: historyManager
    }

    Component.onCompleted: {
        historyManager.initList()
    }

    Component.onDestruction: {
        historyManager.wipeData()
    }
}
