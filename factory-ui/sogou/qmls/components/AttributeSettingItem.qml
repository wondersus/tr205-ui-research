import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"
import "../components"
import "../popups"
import "../settings"
import "../translator"

Item {
    width: parent.width
    height: 88

    property alias title: txtTips.text
    property alias model: repeater.model
    property alias leftBtnSource: leftButton.source
    property alias rightBtnSource: rightButton.source
    property alias valueColor: rectValue.valueColor
    property alias value: rectValue.value

    signal leftBtnClicked
    signal rightBtnClicked
    signal centerClicked(int index)

    Item {
        id: itemTips
        width: parent.width
        height: 24

        AppText {
            id: txtTips
            anchors {
                top: parent.top
                left: parent.left
                leftMargin: 12
            }
            font.pixelSize: AppTheme.currentTheme.font_size_cn_16
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        }
    }

    Row {
        anchors {
            top: itemTips.bottom
            topMargin: 8
            left: parent.left
            leftMargin: 12
            right: parent.right
            rightMargin: 12
        }
        spacing: 2

        BorderIconButton {
            id: leftButton
            width: 56
            height: 56
            radius: 8
            rightTop: true
            rightBottom: true
            onClicked: leftBtnClicked()
        }

        Rectangle {
            id: rectValue
            width: 180
            height: 56
            color: AppTheme.currentTheme.color_elevation_bg_low

            property int value: 0
            property color valueColor: AppTheme.currentTheme.color_cyan_primary

            Row {
                anchors.centerIn: parent
                spacing: 1
                Repeater {
                    id: repeater
                    model: 5
                    delegate: Rectangle {
                        width: 150 / repeater.count
                        height: 4
                        color: (index + 1) <= rectValue.value ? rectValue.valueColor : AppTheme.currentTheme.color_elevation_bg_high

                        MouseArea {
                            anchors.fill: parent
                            anchors.topMargin: -25
                            anchors.bottomMargin: -25
                            onClicked: centerClicked(index)
                        }
                    }
                }
            }
        }

        BorderIconButton {
            id: rightButton
            width: 56
            height: 56
            radius: 8
            leftTop: true
            leftBottom: true
            onClicked: rightBtnClicked()
        }
    }
}
