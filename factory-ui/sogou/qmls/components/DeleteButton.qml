import QtQuick 2.9

import "../AppUI"

Rectangle {
    id: control
    color: AppTheme.currentTheme.color_red_primary
    opacity: mouseArea.pressed ? 0.4 : 1.0
    radius: 8

    property alias text: delBtn.text

    signal clicked

    AppText {
        id: delBtn
        anchors.centerIn: parent
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        font.weight: Font.DemiBold
        elide: Text.ElideRight
        maximumLineCount: 1
        color: AppTheme.currentTheme.color_red_secondary
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            control.clicked()
        }
    }
}
