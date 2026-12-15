import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"
import "../settings"

Drawer {
    id: control
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    focus: true
    modal: true
    margins: 0
    padding: 0
    topPadding: 0
    bottomPadding: 0
    leftPadding: 0
    rightPadding: 0
    visible: false
    edge: Qt.LeftEdge
    interactive: position > 0

    default property alias content: pData.data
    property alias backgroundColor: bg.color

    enter: Transition {
        NumberAnimation {
            property: "position"
            from: position
            to: 1.0
            duration: AppTheme.currentTheme.var_drawer_enter_duration
            easing.type: Easing.OutCirc
        }
    }

    exit: Transition {
        NumberAnimation {
            property: "position"
            from: position
            to: 0
            duration: AppTheme.currentTheme.var_drawer_enter_duration
            easing.type: Easing.OutCirc
        }
    }

    Rectangle {
        id: bg
        x: 75
        y: -75
        width: AppTheme.currentTheme.var_screen_height
        height: AppTheme.currentTheme.var_screen_width
        color: AppTheme.currentTheme.color_base_bg_primary
        rotation: 90

        FocusScope {
            id: pData
            anchors.fill: parent
        }
    }

    onOpened: AppSettings.isPopupShow = true
    onClosed: AppSettings.isPopupShow = false

    Component.onDestruction: {
        AppSettings.isPopupShow = false
    }
}
