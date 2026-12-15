import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"

Button {
    id: control
    width: 316
    height: 56
    text: ""
    font.weight: Font.DemiBold
    font.pixelSize: AppTheme.currentTheme.font_size_cn_20
    scale: control.pressed ? AppTheme.currentTheme.var_scale_size : 1.0
    opacity: control.pressed ? 0.4 : 1.0
    enabled: !isDownloading
    leftPadding: 10

    property bool isDownloading: false
    property real percent: 0.0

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
        id: background
        implicitWidth: 100
        implicitHeight: 40
        color: AppTheme.currentTheme.color_elevation_bg_low
        radius: 8

        Rectangle {
            width: percent / 100 * parent.width
            height: parent.height
            color: AppTheme.currentTheme.color_cyan_secondary
            radius: 8
        }
    }

    contentItem: AppText {
        id: contentItem
        text: control.text
        color: AppTheme.currentTheme.color_cyan_primary
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignVCenter
        font: control.font
    }
}
