import QtQuick 2.9
import "../AppUI"

Item {
    id: control
    width: 96
    height: 90
    opacity: mouseArea.pressed ? 0.4 : 1.0

    property alias source: img.source
    property alias text: txt.text

    signal clicked

    Column {
        spacing: 10
        anchors.horizontalCenter: parent.horizontalCenter
        AppImageBase {
            id: img
        }

        AppText {
            id: txt
            anchors.horizontalCenter: parent.horizontalCenter
            font.weight: Font.DemiBold
            font.pixelSize: 16
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: control.clicked()
    }
}
