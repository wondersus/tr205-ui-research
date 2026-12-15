import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

Switch {
    id: control
    indicator: AppIcon {
        x: control.leftPadding
        y: parent.height / 2 - height / 2
        source: control.checked ? AppTheme.currentTheme.icon_switch_on : AppTheme.currentTheme.icon_switch_off
    }
}
