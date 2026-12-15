import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"

Popup {
    id: drawer
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    focus: true
    modal: true
    margins: 0
    padding: 0
    topPadding: 0
    visible: false

    default property alias content: pData.data
    property alias loader: sysLoader

    background: Rectangle {
        id: bg
        anchors.fill: parent
        color: AppTheme.currentTheme.color_base_bg_primary
    }

    FocusScope {
        id: pData
        anchors.fill: parent
        rotation: configManager.isLeftHand ? 180 : 0

        Loader {
            id: sysLoader
            anchors.fill: parent
        }
    }

    onOpened: AppSettings.isPopupShow = true
    onClosed: AppSettings.isPopupShow = false

    Component.onDestruction: {
        AppSettings.isPopupShow = false
    }
}
