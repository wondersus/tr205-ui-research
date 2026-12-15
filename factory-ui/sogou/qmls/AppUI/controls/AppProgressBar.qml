import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

ProgressBar {
    id: control
    height: 2

    background: Rectangle {
        width: control.width
        height: 2
        color: "#33F2F3FA"
    }

    contentItem: Item {
        width: control.width
        height: 2

        Rectangle {
            width: control.visualPosition * parent.width
            height: parent.height
            radius: control.height
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        }
    }
}
