import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../translator"

KeyboardFlow {
    id: control

    Repeater {
        model: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "%", "-", "+", "×"]
        KeyboardKey {
            btnEnabled: {
                if (canInputSymbol)
                    return true
                if (modelData === "%" || modelData === "-" || modelData === "+"
                        || modelData === "×") {
                    return false
                } else {
                    return true
                }
            }
            text: modelData
            onClicked: {
                if (!canInputSymbol) {
                    if (modelData === "%" || modelData === "-"
                            || modelData === "+" || modelData === "×") {
                        return
                    }
                }

                control.clicked(text)
            }
        }
    }

    KeyboardKey {
        btnEnabled: canConvert
        width: 65
        text: "abc"
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_high

        onClicked: {
            control.converted()
        }
    }

    KeyboardKey {
        btnEnabled: canBlankSpace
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
