import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

Item {
    id: enText
    property string type: "singelWord"
    property alias text: contentText.text
    property alias fontSize: contentText.font.pixelSize

    clip: true
    width: contentText.width
    height: contentText.height + underLine.height + underLine.anchors.topMargin

    Text {
        id: contentText
        anchors.top: parent.top
        font.weight: Font.DemiBold
        font.pixelSize: AppTheme.currentTheme.font_size_en_22
        color: AppTheme.currentTheme.color_cyan_primary
        opacity: 1
        font.family: "Source Han Serif SC"
    }

    Rectangle {
        id: underLine
        height: 3
        radius: 1.5
        width: contentText.width
        anchors.top: contentText.bottom
        anchors.topMargin: -2
        color: AppTheme.currentTheme.color_elevation_bg_middle
        visible: type != "unknown"
    }
}
