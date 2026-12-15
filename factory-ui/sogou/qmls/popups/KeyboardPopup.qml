import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"
import "../components/keyboard"
import "../translator"
import "../settings"

KeyboardDrawer {
    id: keyboard
    flickable.contentHeight: 152
    clip: true
    maxLength: 11
    enterEnabled: inputData.length >= maxLength
    enterText: PenTr.next_step

    property bool canConvert: true
    property bool canBlankSpace: true
    property bool canInputSymbol: true

    property bool needAutoEnter: false
    property int keyboardType: PenSettings.keyboard_number
    signal autoEntered

    onInputDataChanged: {
        if (inputData.length === maxLength && needAutoEnter) {
            autoEntered()
        }
    }

    Loader {
        id: loader
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.leftMargin: 6
        anchors.right: parent.right
        anchors.rightMargin: 6
        anchors.bottom: parent.bottom

        sourceComponent: loadKeyboard()

        onSourceComponentChanged: {
            if (sourceComponent === numberKeyboard) {
                keyboard.flickable.contentHeight = 152
            } else {
                keyboard.flickable.contentHeight = 248
            }
        }

        function loadKeyboard() {
            switch (keyboardType) {
            case PenSettings.keyboard_number:
                return numberKeyboard
            case PenSettings.keyboard_lower:
                return lowerKeyboard
            case PenSettings.keyboard_upper:
                return upperKeyboard
            case PenSettings.keyboard_symbol:
                return symbolKeyboard
            }
        }
    }

    Component {
        id: numberKeyboard

        NumberKeyboard {
            canBlankSpace: keyboard.canBlankSpace
            canConvert: keyboard.canConvert
            canInputSymbol: keyboard.canInputSymbol

            onClicked: {
                keyboard.inputData += key
            }

            onConverted: {
                keyboardType = PenSettings.keyboard_lower
            }

            onRemoved: {
                keyboard.inputData = keyboard.inputData.substring(
                            0, keyboard.inputData.length - 1)
            }
        }
    }

    Component {
        id: lowerKeyboard
        LetterKeyboard {
            canBlankSpace: keyboard.canBlankSpace
            canConvert: keyboard.canConvert
            canInputSymbol: keyboard.canInputSymbol
            lowMode: true

            onClicked: {
                keyboard.inputData += key
            }

            onConverted: {
                keyboardType = PenSettings.keyboard_upper
            }

            onRemoved: {
                keyboard.inputData = keyboard.inputData.substring(
                            0, keyboard.inputData.length - 1)
            }
        }
    }

    Component {
        id: upperKeyboard
        LetterKeyboard {
            canBlankSpace: keyboard.canBlankSpace
            canConvert: keyboard.canConvert
            canInputSymbol: keyboard.canInputSymbol
            lowMode: false

            onClicked: {
                keyboard.inputData += key
            }

            onConverted: {
                keyboardType = PenSettings.keyboard_symbol
            }

            onRemoved: {
                keyboard.inputData = keyboard.inputData.substring(
                            0, keyboard.inputData.length - 1)
            }
        }
    }

    Component {
        id: symbolKeyboard
        SymbolKeyboard {
            canBlankSpace: keyboard.canBlankSpace
            canConvert: keyboard.canConvert
            canInputSymbol: keyboard.canInputSymbol

            onClicked: {
                keyboard.inputData += key
            }

            onConverted: {
                keyboardType = PenSettings.keyboard_number
            }

            onRemoved: {
                keyboard.inputData = keyboard.inputData.substring(
                            0, keyboard.inputData.length - 1)
            }
        }
    }
}
