import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

Item {
    id: enText
    property string type: "word"
    property alias text: contentText.text
    property alias fontSize: contentText.font.pixelSize

    clip: true
    width: contentText.width
    height: contentText.height + underLine.height + underLine.anchors.topMargin

    Text {
        id: contentText
        anchors.top: parent.top
        font.family: "Gilroy Bold"
        font.pixelSize: AppTheme.currentTheme.font_size_en_22
        color: AppTheme.currentTheme.color_cyan_primary
        lineHeightMode: Text.FixedHeight
        lineHeight: font.pixelSize + 4
        verticalAlignment: Text.AlignBottom
        opacity: type == "wrongWord" ? 0.4 : 1
    }

    Rectangle {
        id: underLine
        height: 3
        radius: 1.5
        width: contentText.width
        anchors.top: contentText.bottom
        anchors.topMargin: -3
        color: AppTheme.currentTheme.color_elevation_bg_middle
        visible: type != "unknown"
    }
}
