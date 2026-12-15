import QtQuick 2.9
import QtQuick.Controls 2.2

ListView {
    id: listView
    anchors.left: parent.left
    anchors.right: parent.right
    clip: true

    ScrollIndicator.vertical: ScrollIndicator {}
}
