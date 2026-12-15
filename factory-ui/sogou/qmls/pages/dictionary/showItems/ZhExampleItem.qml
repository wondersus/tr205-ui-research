import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: exampleItem
    height: listView.height
    property alias dataModel: listView.model

    ListView {
        id: listView
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: contentHeight
        interactive: false

        delegate: Item{
            width: exampleItem.width
            height: enText.height + (zhText.visible ? zhText.height : 0) + 8
            Text {
                id: indexText
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.top:enText.top
                anchors.topMargin: 4
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                font.family: "Gilroy"
                text: dataModel.count === 1 ? "" : (index + 1) + "."
            }

            Text {
                id: enText
                anchors.left: parent.left
                anchors.leftMargin: indexText.text == "" ? 12 : 32
                anchors.right: parent.right
                anchors.rightMargin: 12
                anchors.top: parent.top
                verticalAlignment: Text.AlignTop
                wrapMode: Text.Wrap
                lineHeight: 24
                lineHeightMode: Text.FixedHeight
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                font.weight: Font.DemiBold
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                text: model.mean
            }

            Text {
                id: zhText
                anchors.top: enText.bottom
                anchors.topMargin: 4
                anchors.left: parent.left
                anchors.leftMargin: indexText.text == "" ? 12 : 32
                anchors.right: parent.right
                anchors.rightMargin: 12
                verticalAlignment: Text.AlignTop
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
                wrapMode: Text.Wrap
                lineHeight: 24
                lineHeightMode: Text.FixedHeight
                text: model.example
                visible: text != ""
            }
        }
    }
}
