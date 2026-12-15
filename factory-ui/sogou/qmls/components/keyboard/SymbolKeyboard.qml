import QtQuick 2.9

import "../../AppUI"
import "../../components"
import "../../translator"

KeyboardFlow {
    id: control

    Repeater {
        model: ["(", ")", "_", "-", "+", "=", "^", "$", "*", "%", "¥", "\\", ".", ",", "?", "!", "‘", ":", "…", "~", "@", ";", "“", "/", "#", "&"]
        KeyboardKey {
            text: modelData
            onClicked: {
                control.clicked(text)
            }
        }
    }

    KeyboardKey {
        enabled: canConvert
        width: 65
        text: "123"
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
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
