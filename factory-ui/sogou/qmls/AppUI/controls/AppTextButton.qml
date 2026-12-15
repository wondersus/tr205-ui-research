import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

Button {
    id: control
    text: ""
    leftPadding: 8
    rightPadding: 8
    topPadding: 0
    bottomPadding: 0
    padding: 0
    font.pixelSize: AppTheme.currentTheme.font_size_cn_16

    property alias textColor: contentItem.color
    property alias backgroundColor: background.color
    property alias radius: background.radius
    property alias horizontalAlignment: contentItem.horizontalAlignment
    property alias verticalAlignment: contentItem.verticalAlignment

    background: Rectangle {
        id: background
        implicitWidth: 100
        implicitHeight: 40
        color: AppTheme.currentTheme.color_transparent
        radius: AppTheme.currentTheme.var_button_radius
    }

    contentItem: AppText {
        id: contentItem
        text: control.text
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideMiddle
        maximumLineCount: 1
        font: control.font
        opacity: control.pressed ? 0.4 : 1.0
    }
}
