import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

AppDrawerEx {
    id: drawer
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_toast_height
    backgroundColor: AppTheme.currentTheme.color_elevation_bg_high
    modal: false
    interactive: false

    property alias contentText: txtContent.text
    property alias interval: timer.interval
    property alias running: timer.running
    property bool autoClose: false
    property alias isLoading: imgLoading.visible

    AppRotationImage {
        id: imgLoading
        visible: false
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 12
        source: AppTheme.currentTheme.icon_loading
        running: isLoading
    }

    AppText {
        id: txtContent
        anchors {
            left: parent.left
            leftMargin: isLoading ? 40 : 12
            right: parent.right
            rightMargin: 12
            verticalCenter: parent.verticalCenter
        }
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold
        elide: Text.ElideRight
        maximumLineCount: 1
        horizontalAlignment: Text.AlignLeft
    }

    Timer {
        id: timer
        interval: 2000
        repeat: false

        onTriggered: {
            drawer.close()
        }
    }

    onOpened: {
        if (autoClose) {
            timer.start()
        }
    }

    onClosed: {
        timer.stop()
    }
}
