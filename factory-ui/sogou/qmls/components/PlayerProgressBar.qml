import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"

Slider {
    id: control
    value: 0.5

    background: Rectangle {
        x: control.leftPadding
        y: control.topPadding + control.availableHeight / 2 - height / 2
        implicitWidth: 200
        implicitHeight: 2
        width: control.availableWidth
        height: implicitHeight
        radius: 1
        color: "#33F2F3FA"

        Rectangle {
            width: control.visualPosition * parent.width
            height: parent.height
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            radius: 2
        }
    }

    handle: Rectangle {
        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        y: control.topPadding + control.availableHeight / 2 - height / 2
        implicitWidth: 8
        implicitHeight: 8
        radius: 4
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
    }
}
