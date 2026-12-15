import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: zhPhoneticListItem
    height: listView.height
    property alias phoneticModel: listView.model
    property bool autoPlay: false

    ListView {
        id: listView
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: contentHeight
        interactive: false

        delegate: Item{
            width: zhPhoneticListItem.width
            height: playBtn.height + playBtn.anchors.topMargin +
                    exampleItem.height + 12

            PlayBtn {
                id: playBtn
                anchors.top: parent.top
                anchors.topMargin: visible ? 12 : 0
                anchors.left: parent.left
                anchors.leftMargin: 12
                playContent: model.shengdiao
                visible: phoneticModel.count > 1
                height: visible ? 24 : 0
                isEnTTSLang: false
                isAutoPlay: visible && index == 0 && zhPhoneticListItem.autoPlay
            }

            Text {
                anchors.left: playBtn.right
                anchors.leftMargin: 2
                anchors.right: parent.right
                anchors.rightMargin: 12
                anchors.verticalCenter: playBtn.verticalCenter
                font.pixelSize: AppTheme.currentTheme.font_size_en_22
                color: AppTheme.currentTheme.color_cyan_primary
                font.family: "Gilroy Bold"
                text: model.pinyin
                visible: phoneticModel.count > 1
                height: visible ? contentHeight : 0
            }

            ZhExampleItem {
                id: exampleItem
                anchors.top: playBtn.bottom
                anchors.topMargin: 12
                anchors.left: parent.left
                anchors.right: parent.right
                dataModel: model.meanList
            }
        }
    }
}
