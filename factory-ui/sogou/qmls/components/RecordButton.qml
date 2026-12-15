import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"
import "../translator"

Button {
    id: control
    leftPadding: 24
    rightPadding: 24
    scale: control.pressed ? AppTheme.currentTheme.var_scale_size : 1.0
    opacity: control.enabled ? (control.pressed ? 0.4 : 1.0) : 0.2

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

    background: Rectangle {
        implicitWidth: 180
        implicitHeight: 48
        color: AppTheme.currentTheme.color_elevation_bg_middle
        radius: 24
    }

    contentItem: Row {
        spacing: 4

        AppImageBase {
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_record_unactived
        }

        AppText {
            anchors.verticalCenter: parent.verticalCenter
            text: PenTr.create_new_record
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            font.weight: Font.DemiBold
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        }
    }
}
