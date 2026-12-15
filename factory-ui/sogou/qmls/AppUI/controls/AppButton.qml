import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"
import "../styles/effects"

Button {
    id: control
    text: ""
    leftPadding: 10
    rightPadding: 10
    topPadding: 12
    bottomPadding: 12
    font.weight: Font.DemiBold

    property int elevation: 1
    property bool outPressed: false
    property bool round: false
    property bool outline: false

    property color backgroundColor: AppTheme.currentTheme.color_cyan_primary
    property color textColor: AppTheme.currentTheme.color_base_bg_primary
    property color textColorDisabled: AppTheme.currentTheme.color_elevation_bg_high

    property alias elide: contentItem.elide
    property alias radius: background.radius
    property alias horizontalAlignment: contentItem.horizontalAlignment
    property alias verticalAlignment: contentItem.verticalAlignment

    scale: (control.pressed
            || outPressed) ? AppTheme.currentTheme.var_scale_size : 1.0
    opacity: (control.pressed || outPressed) ? 0.4 : 1.0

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
        color: backgroundColor
        border.color: backgroundColor
        border.width: 1
        radius: AppTheme.currentTheme.var_button_radius
        layer.enabled: control.enabled || elevation > 0
        layer.effect: ElevationEffect {
            elevation: elevation
        }
    }

    contentItem: AppText {
        id: contentItem
        text: control.text
        color: control.enabled ? textColor : textColorDisabled
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideMiddle
        maximumLineCount: 1
        font: control.font
    }

    states: [
        State {
            name: "round"
            when: round
            PropertyChanges {
                target: background
                radius: height / 2
            }
        },
        State {
            name: "outline"
            when: outline
            PropertyChanges {
                target: background
                color: control.enabled ? (control.pressed ? backgroundColor : AppTheme.currentTheme.color_transparent) : backgroundColor
                border.color: backgroundColor
            }
        }
    ]
}
