import QtQuick 2.9

import "../AppUI"

MouseArea {
    id: control
    width: voiceIcon.width
    height: voiceIcon.height

    property alias isWhiteIcon: voiceIcon.isWhiteIcon
    property alias running: voiceIcon.running
    property alias interval: voiceIcon.interval

    VoiceIcon {
        id: voiceIcon
        anchors.centerIn: parent
        opacity: control.pressed ? 0.4 : 1.0
    }
}
