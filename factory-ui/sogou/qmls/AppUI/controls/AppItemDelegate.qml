import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

ItemDelegate {
    id: control
    text: "ItemDelegate"

    property alias title: txtTitle.text

    contentItem: Item {
        Text {
            id: txtTitle
            anchors.verticalCenter: parent.verticalCenter
            rightPadding: control.spacing
            font: control.font
            color: AppTheme.currentTheme.color_text_default
            opacity: control.hovered ? 0.4 : 0.6
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }

        Text {
            id: txtContent
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: icon.left
            text: control.text
            font: control.font
            color: AppTheme.currentTheme.color_text_default
            opacity: control.hovered ? 0.4 : 1.0
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }

        AppIcon {
            id: icon
            anchors.right: parent.right
            anchors.rightMargin: control.spacing
            anchors.verticalCenter: parent.verticalCenter
            source: "../../../assets/images/btn_go.png"
            sourceSize: Qt.size(23, 36)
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
