import QtQuick 2.9
import QtQuick.Controls 2.2
import Qt.labs.folderlistmodel 2.1

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: photoAlbumPage
    title: PenTr.photo_album

    GridView {
        anchors.fill: parent
        topMargin: 6
        bottomMargin: 6
        leftMargin: 1
        rightMargin: 1
        clip: true

        cellWidth: 106
        cellHeight: 59

        model: globalManager.getAllFileList("/sdcard/albums/")
        delegate: Item {
            width: 106
            height: 59

            AppImageBase {
                anchors.centerIn: parent
                width: 104
                height: 55
                source: "file://" + modelData
                fillMode: Image.PreserveAspectFit

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        drawer.open()
                        drawer.source = "file://" + modelData
                    }
                }
            }
        }
    }

    AppDrawer {
        id: drawer
        interactive: false

        property alias source: sourceImage.source

        Flickable {
            id: flick
            anchors.fill: parent
            boundsBehavior: Flickable.StopAtBounds
            contentHeight: iContainer.height
            contentWidth: 320
            clip: true

            BusyIndicator {
                id: busy
                running: false
                anchors.centerIn: parent
                z: 2
            }

            Item {
                id: iContainer
                width: 320
                height: Math.max(sourceImage.height, flick.height)

                AppImageBase {
                    id: sourceImage
                    width: 320
                    anchors.centerIn: parent
                    asynchronous: true
                    source: url
                    fillMode: Image.PreserveAspectFit

                    onStatusChanged: {
                        if (status === Image.Ready) {
                            busy.running = false
                        } else if (status === Image.Error) {
                            busy.running = false
                        } else if (status === Image.Loading) {
                            busy.running = true
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onDoubleClicked: {
                        drawer.close()
                    }
                }
            }

            ScrollIndicator.vertical: ScrollIndicator {}
        }
    }
}
