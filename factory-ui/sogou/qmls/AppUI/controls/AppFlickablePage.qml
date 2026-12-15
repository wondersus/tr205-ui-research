import QtQuick 2.9
import QtQuick.Controls 2.2

AppPage {
    default property alias content: pData.data
    property alias flickable: appFlickable
    property alias scrollIndicator: verticalScrollIndicator

    AppFlickable {
        id: appFlickable
        width: parent.width
        height: parent.height
        clip: true

        FocusScope {
            id: pData
            anchors.fill: parent
        }

        ScrollIndicator.vertical: ScrollIndicator {
            id: verticalScrollIndicator
            //visible: false
        }
    }
}
