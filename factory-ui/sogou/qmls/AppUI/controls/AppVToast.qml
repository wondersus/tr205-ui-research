import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"
import "../settings"

Rectangle {
    id: control
    y: AppTheme.currentTheme.var_screen_width
    width: AppTheme.currentTheme.var_screen_height
    height: txtContent.textHeight + 24
    color: AppTheme.currentTheme.color_elevation_bg_high
    visible: false

    property alias contentText: txtContent.text
    property alias interval: timer.interval
    property alias running: timer.running
    property bool autoClose: false

    property bool show: false

    function open() {
        show = true

        if (autoClose) {
            timer.start()
        }
    }

    function close() {
        show = false
        timer.stop()
    }

    state: "hide"
    states: [
        State {
            name: "show"
            when: show
            PropertyChanges {
                target: control
                y: AppTheme.currentTheme.var_screen_width - control.height
            }
        },
        State {
            name: "hide"
            when: !show
            PropertyChanges {
                target: control
                y: AppTheme.currentTheme.var_screen_width
            }
        }
    ]

    transitions: Transition {
        onRunningChanged: {
            if (running == true && show) {
                control.visible = true
            }

            if (running == false && !show) {
                control.visible = false
            }
        }

        PropertyAnimation {
            property: "y"
            duration: AppTheme.currentTheme.var_drawer_enter_duration
            easing.type: Easing.OutCirc
        }
    }

    AppText {
        id: txtContent
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        padding: 12
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold
        wrapMode: Text.Wrap
        width: 146
        horizontalAlignment: Text.AlignLeft
    }

    Timer {
        id: timer
        interval: 2000
        repeat: false

        onTriggered: {
            control.close()
        }
    }
}
