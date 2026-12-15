import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

PageIndicator {
    id: indicator
    height: 10
    padding: 0

    background: Rectangle {
        anchors.fill: parent
        color: "transparent"
    }

    delegate: Rectangle {
        width: 10
        height: 3
        radius: 1.5
        color: index === indicator.currentIndex ? AppTheme.currentTheme.color_gray_contrast_stronger_glow : AppTheme.currentTheme.color_elevation_bg_high

        Behavior on color {
            ColorAnimation {
                duration: 200
            }
        }
    }
}
