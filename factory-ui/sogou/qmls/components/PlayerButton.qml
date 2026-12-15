import QtQuick 2.9
import "../AppUI"

Item {
    id: control
    width: 56
    height: 56
    scale: mouseArea.pressed ? AppTheme.currentTheme.var_scale_size : 1.0
    opacity: mouseArea.pressed ? 0.4 : 1.0

    property bool isPlay: false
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
        radius: 28
        color: AppTheme.currentTheme.color_red_primary

        AppImageBase {
            anchors.centerIn: parent
            source: isPlay ? AppTheme.currentTheme.icon_pause_video_btn : AppTheme.currentTheme.icon_play_video_btn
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
