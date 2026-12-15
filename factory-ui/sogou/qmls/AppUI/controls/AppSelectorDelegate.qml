import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

RadioDelegate {
    id: control
    text: ""
    checked: true
    leftPadding: 12
    rightPadding: 12
    font.pixelSize: AppTheme.currentTheme.font_size_cn_20
    font.weight: Font.DemiBold

    contentItem: AppText {
        rightPadding: control.indicator.width + control.spacing
        text: control.text
        font: control.font
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        opacity: control.pressed ? 0.4 : 1.0
        elide: Text.ElideRight
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignLeft
    }

    indicator: Item {
        implicitWidth: 24
        implicitHeight: 24
        x: control.width - width - control.rightPadding
        y: parent.height / 2 - height / 2

        AppIcon {
            source: AppTheme.currentTheme.icon_select
            visible: control.checked
        }
    }

    background: Rectangle {
        implicitWidth: AppTheme.currentTheme.var_list_cell_width
        implicitHeight: AppTheme.currentTheme.var_list_cell_height
        color: AppTheme.currentTheme.color_elevation_bg_low
        opacity: control.pressed ? 0.4 : 1.0
        radius: 8
    }
}
