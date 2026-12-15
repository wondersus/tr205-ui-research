import QtQuick 2.9

Item {
    id: control
    signal doubleClicked
    signal clicked

    property int clickNum: 0
    property alias pressed: mouseArea.pressed

    Timer {
        id: clickTimer
        interval: 300
        onTriggered: {
            clickNum = 0
            clickTimer.stop()
            control.clicked()
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent

        onClicked: {
            clickNum++
            if (clickNum == 1) {
                clickTimer.start()
            }
            if (clickNum == 2) {
                clickNum = 0
                clickTimer.stop()
                control.doubleClicked()
            }
        }
    }
}
