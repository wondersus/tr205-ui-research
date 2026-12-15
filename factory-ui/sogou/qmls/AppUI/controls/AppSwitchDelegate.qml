import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

SwitchDelegate {
    id: control
    text: ""
    checked: true
    font.pixelSize: AppTheme.currentTheme.font_size_cn_20
    font.weight: Font.DemiBold

    property bool isLoading: false

    contentItem: AppText {
        rightPadding: control.indicator.width + control.spacing
        text: control.text
        font: control.font
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        elide: Text.ElideRight
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignLeft
    }

    //    indicator: AppIcon {
    //        x: control.width - width - control.rightPadding
    //        y: parent.height / 2 - height / 2
    //        source: control.checked ? AppTheme.currentTheme.icon_switch_on : AppTheme.currentTheme.icon_switch_off
    //    }
    indicator: Item {
        x: control.width - width - control.rightPadding
        y: parent.height / 2 - height / 2
        width: isLoading ? imgLoading.sourceSize.width : imgSwitch.sourceSize.width
        height: isLoading ? imgLoading.sourceSize.height : imgSwitch.sourceSize.height

        AppIcon {
            id: imgSwitch
            visible: !isLoading
            source: control.checked ? AppTheme.currentTheme.icon_switch_on : AppTheme.currentTheme.icon_switch_off
        }

        AppRotationImage {
            id: imgLoading
            visible: isLoading
            source: AppTheme.currentTheme.icon_loading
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
