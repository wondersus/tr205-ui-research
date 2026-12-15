import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"

AppBorderRectangle {
    id: control
    width: 88
    height: 48
    radius: 24
    color: AppTheme.currentTheme.color_elevation_bg_middle

    property url source
    property url sourceDisabled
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

    AppIcon {
        id: contentItem
        anchors.centerIn: parent
        source: control.enabled ? control.source : control.sourceDisabled
    }

    MouseArea {
        id: mouseArea
        enabled: control.enabled
        anchors.fill: parent
        onClicked: control.clicked()
    }
}
