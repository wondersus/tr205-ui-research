import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

Item {
    id: usualItem
    height: model.count === 0 ? 0 : listView.height + 2
    property alias model: listView.model
    clip: true

    ListView {
        id: listView
        anchors.top: parent.top
        anchors.topMargin: 2
        anchors.left: parent.left
        anchors.right: parent.right
        height: contentHeight
        interactive: false

        delegate: Item{
            height: valueTex.height
            width: parent.width
            Text {
                id: posText
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.top: valueTex.top
                anchors.topMargin: 1
                font.pixelSize: AppTheme.currentTheme.font_size_en_20
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                font.weight: Font.DemiBold
                font.family: "Gilroy"
                text: model.pos
            }

            Text {
                id: valueTex
                anchors.left: posText.right
                anchors.leftMargin: posText.text == "" ? 0 : 4
                anchors.right: parent.right
                anchors.rightMargin: 12
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                font.weight: Font.DemiBold
                wrapMode: Text.WordWrap
                text: model.value
            }
        }
    }
}
