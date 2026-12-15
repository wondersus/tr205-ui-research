import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

CheckBox {
    id: control

    property alias sourceSize: indicatorIcon.sourceSize

    indicator: AppIcon {
        id: indicatorIcon
        source: AppTheme.currentTheme.icon_checkbox_unchecked
        sourceSize: AppTheme.currentTheme.size_icon_checkbox

        AppIcon {
            visible: control.checked
            source: AppTheme.currentTheme.icon_checkbox_checked
            sourceSize: indicatorIcon.sourceSize
        }
    }
}
