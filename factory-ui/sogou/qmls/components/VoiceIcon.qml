import QtQuick 2.9
import "../AppUI"

AppImageBase {
    id: control
    source: isWhiteIcon ? AppTheme.currentTheme.icon_volume_off_white : AppTheme.currentTheme.icon_volume_filled_blue

    property bool isWhiteIcon: true
    property alias running: timer.running
    property alias interval: timer.interval

    Timer {
        id: timer
        interval: 400
        repeat: true

        property int index: 0

        onTriggered: {
            index++

            if (index > 2) {
                index = 0
            }

            control.source = isWhiteIcon ? AppTheme.currentTheme.getVolumnWhiteIcon(
                                               index) : AppTheme.currentTheme.getVolumnBlueIcon(
                                               index)
        }

        onRunningChanged: {
            if (!running) {
                control.source = isWhiteIcon ? AppTheme.currentTheme.icon_volume_off_white : AppTheme.currentTheme.icon_volume_filled_blue
            }
        }
    }
}
