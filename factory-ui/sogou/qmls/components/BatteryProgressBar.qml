import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"

ProgressBar {
    id: control
    width: 21
    height: 10

    background: Rectangle {
        width: control.width
        height: control.height
        color: AppTheme.currentTheme.color_transparent
    }

    contentItem: Item {
        width: control.width
        height: control.height

        Rectangle {
            width: control.width
            height: control.height
            radius: 2
            color: globalManager.batPercent <= 20 ? AppTheme.currentTheme.color_battery_lower : (globalManager.isBatCharging ? AppTheme.currentTheme.color_battery_charging : AppTheme.currentTheme.color_battery_normal)
        }

        Rectangle {
            anchors.right: parent.right
            width: 21 - control.visualPosition * control.width
            height: 10
            color: AppTheme.currentTheme.color_base_bg_primary
        }
    }
}
