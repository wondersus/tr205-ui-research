import QtQuick 2.9
import "../AppUI"

Item {
    id: control
    width: 58
    height: 58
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
        radius: 29
        color: AppTheme.currentTheme.color_white

        Rectangle {
            width: 54
            height: 54
            anchors.centerIn: parent
            radius: 27
            color: AppTheme.currentTheme.color_base_bg_primary

            Rectangle {
                width: 24
                height: 24
                anchors.centerIn: parent
                radius: 8
                color: AppTheme.currentTheme.color_red_primary
            }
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
