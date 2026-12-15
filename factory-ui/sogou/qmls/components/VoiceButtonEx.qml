import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"

Rectangle {
    id: control
    width: 88
    height: 48
    radius: 24
    color: AppTheme.currentTheme.color_elevation_bg_middle

    property url source
    property url sourceDisabled
    property alias isWhiteIcon: voiceIcon.isWhiteIcon
    property alias running: voiceIcon.running
    property alias interval: voiceIcon.interval
    signal clicked

    scale: mouseArea.pressed ? AppTheme.currentTheme.var_scale_size : 1.0
    opacity: mouseArea.pressed ? 0.4 : 1.0

    Behavior on opacity {
        OpacityAnimator {
            duration: AppTheme.currentTheme.var_animation_duration
        }
    }

    Behavior on scale {
        ScaleAnimator {
            duration: AppTheme.currentTheme.var_animation_duration
        }
    }

    VoiceIcon {
        id: voiceIcon
        anchors.centerIn: parent
        opacity: control.pressed ? 0.4 : 1.0
    }

    MouseArea {
        id: mouseArea
        enabled: control.enabled
        anchors.fill: parent
        onClicked: control.clicked()
    }
}
