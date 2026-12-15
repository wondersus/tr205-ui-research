import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"

StackView {
    id: sogouPageStack
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height

    popEnter: Transition {
        id: popEnter
        XAnimator {
            /*from: popEnter.ViewTransition.item.pos;*/
            to: 0
            duration: 400
            easing.type: Easing.OutCubic
        }
    }

    NumberAnimation {
        id: backAnimation
        property int fromX: 0
        target: currentItem
        property: "x"
        duration: 200
        from: fromX
        to: 0
    }

    MouseArea {
        id: backArea
        width: 12
        property real startX: 0
        property real preItemX: 0
        property real endX: 0
        anchors.top: parent.top
        anchors.topMargin: 28
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        propagateComposedEvents: false
        visible: (currentItem != null && currentItem.slidePopEnabled)
        z: 100

        onPressed: {
            startX = mouseX
            preItemX = sogouPageStack.get(sogouPageStack.depth - 2).x
            mouse.accepted = true
        }

        onReleased: {
            if (endX - startX >= (sogouPageStack.width / 3)) {
                currentItem.slidePopped()
                sogouPageStack.pop()
            } else {
                if (endX > startX) {
                    backAnimation.fromX = endX - startX
                    backAnimation.start()
                    sogouPageStack.get(sogouPageStack.depth - 2).x = preItemX
                }
            }
            mouse.accepted = true
        }

        onCanceled: {
            if (endX - startX >= (sogouPageStack.width / 3)) {
                currentItem.slidePopped()
                sogouPageStack.pop()
            } else {
                if (endX > startX) {
                    backAnimation.fromX = endX - startX
                    backAnimation.start()
                    sogouPageStack.get(sogouPageStack.depth - 2).x = preItemX
                }
            }
        }

        onMouseXChanged: {
            endX = mouseX
            if (endX > startX) {
                sogouPageStack.currentItem.x = (endX - startX)

                if (preItemX < 0) {
                    sogouPageStack.get(
                                sogouPageStack.depth - 2).x = preItemX + (endX - startX)
                }
            } else {
                sogouPageStack.currentItem.x = 0
                if (preItemX < 0) {
                    sogouPageStack.get(sogouPageStack.depth - 2).x = preItemX
                }
            }
        }
    }
}
