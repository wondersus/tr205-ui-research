import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

AppListView {
    id: listView

    signal selected(int index)

    delegate: AppSelectorDelegate {
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        text: modelData
        checked: index === listView.currentIndex

        onClicked: {
            listView.selected(index)
        }
    }
}
