import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

Pane {
    id: control

    property alias radius: bg.radius
    property alias backgroundColor: bg.color

    implicitWidth: Math.max(background ? background.implicitWidth : 0,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(background ? background.implicitHeight : 0,
                             contentHeight + topPadding + bottomPadding)

    contentWidth: contentItem.implicitWidth
                  || (contentChildren.length === 1 ? contentChildren[0].implicitWidth : 0)
    contentHeight: contentItem.implicitHeight
                   || (contentChildren.length === 1 ? contentChildren[0].implicitHeight : 0)

    leftPadding: 10
    rightPadding: 10
    topPadding: 12
    bottomPadding: 12
    background: Rectangle {
        id: bg
        radius: 8
    }
}
