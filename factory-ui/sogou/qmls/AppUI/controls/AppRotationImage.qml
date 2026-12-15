import QtQuick 2.9

import "../styles"

AppImageBase {
    id: image

    property alias running: animation.running
    property alias duration: animation.duration

    RotationAnimation on rotation {
        id: animation
        running: true
        loops: Animation.Infinite
        from: 0
        to: 360
        duration: 1000
    }
}
