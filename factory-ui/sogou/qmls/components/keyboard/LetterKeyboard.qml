import QtQuick 2.9

import "../../AppUI"
import "../../components"
import "../../translator"

KeyboardFlow {
    id: control

    property bool lowMode: true

    Repeater {
        model: ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"]
        KeyboardKey {
            text: lowMode ? modelData : modelData.toUpperCase()
            onClicked: {
                control.clicked(text)
            }
        }
    }

    KeyboardKey {
        enabled: canConvert
        width: 65
        text: lowMode ? "ABC" : PenTr.symbol
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_high

        onClicked: {
            control.converted()
        }
    }

    KeyboardKey {
        enabled: canBlankSpace
        width: 65
        imgVisible: true
        source: AppTheme.currentTheme.icon_space_text

        onClicked: {
            control.clicked(" ")
        }
    }

    KeyboardKey {
        width: 65
        imgVisible: true
        source: AppTheme.currentTheme.icon_delect_text
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_high
        onClicked: {
            control.removed()
        }
    }
}
