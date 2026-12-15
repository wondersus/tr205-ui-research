import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

AppDrawer {
    id: drawer
    default property alias content: pData.data

    property alias iconVisable: imgClose.visible

    FocusScope {
        id: pData
        anchors.fill: parent
    }

    AppImageBase {
        id: imgClose
        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        visible: drawer.visible && drawer.y >= 0
        source: AppTheme.currentTheme.icon_arrow_slide_down
    }
}
