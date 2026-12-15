import QtQuick 2.9

import "../styles"

MouseArea {
    id: control
    width: icon.width
    height: icon.height

    property alias source: icon.source
    property alias sourceSize: icon.sourceSize

    AppImageBase {
        id: icon
        anchors.centerIn: parent
        opacity: control.pressed ? 0.4 : 1.0
    }
}
