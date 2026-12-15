import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

CheckDelegate {
    id: control
    text: "CheckDelegate"
    checked: true

    contentItem: Text {
        rightPadding: control.indicator.width + control.spacing
        text: control.text
        font: control.font
        color: checked ? AppTheme.currentTheme.color_text_primary : AppTheme.currentTheme.color_text_default
        elide: Text.ElideRight
        verticalAlignment: Text.AlignVCenter
    }

    indicator: Item {
        implicitWidth: 36
        implicitHeight: 36
        x: control.width - width - control.rightPadding
        y: parent.height / 2 - height / 2

        AppIcon {
            source: AppTheme.currentTheme.icon_radio_on
            sourceSize: AppTheme.currentTheme.size_icon_radio_on
            visible: control.checked
        }
    }

    background: Rectangle {
        implicitWidth: 320
        implicitHeight: 76
        color: control.hovered ? AppTheme.currentTheme.color_list_hovered : AppTheme.currentTheme.color_list_normal
        opacity: control.hovered ? 0.4 : 1.0
        AppHLine {
            anchors.leftMargin: 8
            anchors.bottom: parent.bottom
        }
    }
}
