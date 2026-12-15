import QtQuick 2.9
import "../AppUI"

Item {
    id: control
    width: 48
    height: 48
    scale: mouseArea.pressed ? AppTheme.currentTheme.var_scale_size : 1.0
    opacity: mouseArea.pressed ? 0.4 : 1.0

    signal clicked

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

    Rectangle {
        anchors.fill: parent
        radius: 24
        color: AppTheme.currentTheme.color_elevation_bg_middle

        AppImageBase {
            anchors.centerIn: parent
            source: AppTheme.currentTheme.icon_delect_white
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: {
            control.clicked()
        }
    }
}
