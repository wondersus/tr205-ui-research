import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

CheckBox {
    id: control
    font.pixelSize: AppTheme.currentTheme.font_size_cn_16

    property alias textColor: text.color
    property alias textOpacity: text.opacity
    property alias source: indicatorIcon.source
    property alias sourceChecked: indicatorCheckedIcon.source

    indicator: AppIcon {
        id: indicatorIcon
        source: AppTheme.currentTheme.icon_checkbox_unchecked

        AppIcon {
            id: indicatorCheckedIcon
            visible: control.checked
            source: AppTheme.currentTheme.icon_checkbox_checked
            sourceSize: indicatorIcon.sourceSize
        }
    }

    contentItem: Text {
        id: text
        anchors.verticalCenter: indicatorIcon.verticalCenter
        text: control.text
        font: control.font
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        verticalAlignment: Text.AlignVCenter
        leftPadding: control.indicator.width
    }
}
