import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"
import "../translator"

Flickable {
    id: scanItem

    property int maximumFontSize: AppTheme.currentTheme.font_size_cn_32
    property int minimumFontSize: AppTheme.currentTheme.font_size_cn_22

    property string contentText: ""
    property alias contentFontSize: resultText.font.pixelSize

    clip: true
    contentWidth: width
    contentHeight: contentText == "" ? resultText.contentHeight :
                   resultText.contentHeight + 10

    onContentHeightChanged: {
        if (contentHeight > height) {
            scanItem.contentY = contentHeight - height
        }
    }

    onContentTextChanged: {
        if (contentText == "") {
            resultText.text = contentText;
            lengthText.text = contentText
            contentFontSize = maximumFontSize;
            return;
        }

        if (contentFontSize == minimumFontSize) {
            resultText.text = contentText;
            return;
        }

        lengthText.text = contentText

        while (lengthText.height > 50 && contentFontSize > minimumFontSize) {
            contentFontSize = contentFontSize - 1;
        }

        resultText.text = contentText;
    }

    TextField {
        id: lengthText

        width: parent.width
        anchors.top: parent.top

        horizontalAlignment: TextInput.AlignLeft
        verticalAlignment: TextInput.AlignVCenter

        font.weight: Font.DemiBold
        font.pixelSize: contentFontSize
        wrapMode: Text.WrapAnywhere

        cursorVisible: true
        cursorDelegate: Rectangle {
            width: 3
            height: contentFontSize
            color: AppTheme.currentTheme.color_cyan_primary
        }

        opacity: 0
    }

    Text {
        id: holderText
        anchors.top: parent.top
        anchors.topMargin: 10
        anchors.left: resultText.left
        anchors.leftMargin: 12
        anchors.right: resultText.right
        text: PenTr.scan_placeholder
        visible: resultText.text == ""
        font.weight: Font.DemiBold
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
    }

    TextField {
        id: resultText

        width: parent.width
        anchors.top: parent.top

//        placeholderText: PenTr.scan_placeholder

        horizontalAlignment: TextInput.AlignLeft
        verticalAlignment: TextInput.AlignVCenter

        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.weight: Font.DemiBold
        font.pixelSize: maximumFontSize
        wrapMode: Text.WrapAnywhere
        cursorPosition: length

        background: Item {}

        cursorVisible: true
        cursorDelegate: Rectangle {
            id: cursorRect
            width: 3
            height: scanItem.contentFontSize
            color: AppTheme.currentTheme.color_cyan_primary
            visible: false

            Timer {
                running: resultText.text != ""
                interval: 500
                repeat: true
                onTriggered: {
                    cursorRect.visible = !cursorRect.visible
                    if (resultText.text == "") {
                        cursorRect.visible = false;
                    }
                }

                onRunningChanged: {
                    cursorRect.visible = running
                }
            }
        }

        MouseArea {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.bottom: parent.bottom
        }
    }

    onVisibleChanged: {
        if (!visible) {
            contentText = ""
        }
    }
}
