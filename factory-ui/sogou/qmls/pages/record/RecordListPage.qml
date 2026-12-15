import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: recordPage
    title: PenTr.record

    Connections {
        target: recordListManager
        ignoreUnknownSignals: true

        onIsSyncChanged: {
            //recordPage.enabled = !isSync
            recordPage.title = isSync ? PenTr.synchronizing : PenTr.record
        }
    }

    Connections {
        target: recUploadManager
        ignoreUnknownSignals: true

        onUserSpaceNotEnough: {
            alert.contentText = msgText
            alert.open()
        }
    }

    Loader {
        anchors.fill: parent
        active: !listView.visible
        sourceComponent: Item {
            RecordButton {
                id: recordButton
                anchors.top: parent.top
                anchors.topMargin: 20
                anchors.horizontalCenter: parent.horizontalCenter

                onClicked: {
                    if (recordManager.checkCanRecord()) {
                        PenSettings.pageStack.pushPage(PenSettings.page_record)
                    } else {
                        console.log("onStorgeNotEnough")
                        alert.contentText = PenTr.rec_disk_can_not_enough
                        alert.open()
                    }
                }
            }

            AppText {
                anchors.top: recordButton.bottom
                anchors.topMargin: 10
                anchors.horizontalCenter: parent.horizontalCenter
                width: 272
                wrapMode: Text.Wrap
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                font.pixelSize: AppTheme.currentTheme.font_size_cn_16
                text: PenTr.login_sync_record
                lineHeight: 0.8
            }
        }
    }

    RecordListView {
        id: listView
        visible: recordListManager.itemCount > 0
        anchors.fill: parent
        model: recordListManager
    }

    Component.onCompleted: {
        recordListManager.initRecordList()
    }

    Component.onDestruction: {
        recordListManager.wipeData()
    }

    AlertPopup {
        id: alert
        btnText: PenTr.got_it
    }
}
