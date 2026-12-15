import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

TextInput {
    id: control
    width: 160
    horizontalAlignment: TextInput.AlignLeft
    verticalAlignment: TextInput.AlignVCenter
    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
    font.pixelSize: AppTheme.currentTheme.font_size_cn_18
    font.family: "Gilroy"
    font.weight: Font.DemiBold
    maximumLength: 11
    cursorPosition: length
    clip: true
    selectByMouse: false

    property alias placeholderText: placeholder.text

    cursorDelegate: Rectangle {
        id: cursorRect
        width: 3
        color: AppTheme.currentTheme.color_cyan_primary

        Timer {
            running: control.focus
            interval: 750
            repeat: true
            onTriggered: {
                cursorRect.visible = !cursorRect.visible
            }
        }
    }

    AppText {
        id: placeholder
        height: font.pixelSize
        width: parent.width
        anchors.verticalCenter: parent.verticalCenter
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: TextInput.horizontalAlignment
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font: control.font
        opacity: !control.text.length && (control.cursorRectangle.x <= 3)
        Behavior on opacity {
            NumberAnimation {
                duration: 200
            }
        }
    }

    onCursorRectangleChanged: {
        if (!control.text.length) {
            placeholder.opacity = Qt.binding(function () {
                return !control.text.length && (control.cursorRectangle.x <= 2)
            })
        }
    }
}
