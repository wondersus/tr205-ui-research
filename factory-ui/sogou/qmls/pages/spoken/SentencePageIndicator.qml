import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"

PageIndicator {
    id: indicator
    topPadding: 0
    bottomPadding: 0
    leftPadding: 0
    rightPadding: 0
    padding: 0
    height: 2
    spacing: 3

    background: Rectangle {
        anchors.fill: parent
        color: AppTheme.currentTheme.color_base_bg_primary
    }

    delegate: Rectangle {
        width: (AppTheme.currentTheme.var_screen_width - 4 - 3
                * (indicator.count - 1)) / indicator.count
        height: 2
        radius: 1
        color: index === indicator.currentIndex ? AppTheme.currentTheme.color_gray_contrast_strong_dark : AppTheme.currentTheme.color_elevation_bg_middle

        Behavior on color {
            ColorAnimation {
                duration: 200
            }
        }
    }
}
