import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

Page {
    id: control
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    StackView.visible: true

    default property alias content: pData.data
    property alias backgroundColor: bg.color

    property bool slidePopEnabled: false
    property bool textScanEnabled: true // 进行扫描是否可用

    signal slidePopped
    signal popped

    Rectangle {
        id: bg
        x: 75
        y: -75
        width: AppTheme.currentTheme.var_screen_height
        height: AppTheme.currentTheme.var_screen_width
        color: AppTheme.currentTheme.color_base_bg_primary
        rotation: configManager.isLeftHand ? -90 : 90

        FocusScope {
            id: pData
            anchors.fill: parent
        }
    }

    Component.onCompleted: {
        AppTheme.isPortrait = true
    }

    Component.onDestruction: {
        AppTheme.isPortrait = false
    }
}
