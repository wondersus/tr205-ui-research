import QtQuick 2.9
import com.sogou.TypeDefine 1.0
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppListView {
    id: recordListView
    spacing: 4
    leftMargin: 2
    rightMargin: 2

    header: Item {
        width: parent.width
        height: 72

        RecordButton {
            anchors.top: parent.top
            anchors.topMargin: 12
            anchors.horizontalCenter: parent.horizontalCenter

            onClicked: {
                if (recordListManager.itemCount >= 20) {
                    alert.contentText = PenTr.record_too_much
                    alert.open()
                } else {
                    if (recordManager.checkCanRecord()) {
                        PenSettings.pageStack.pushPage(PenSettings.page_record)
                    } else {
                        console.log("onStorgeNotEnough")
                        alert.contentText = PenTr.rec_disk_can_not_enough
                        alert.open()
                    }
                }
            }
        }
    }

    footer: Item {
        width: parent.width
        height: 16
    }

    delegate: SlideDeleteRow {
        id: slideRow
        height: 80

        AppRotationImage {
            id: imgLoading
            visible: modelData.uploadState === TypeDefine.Uploading
                     || modelData.downloadState === TypeDefine.Downloading
            anchors.top: parent.top
            anchors.topMargin: 16
            anchors.right: parent.right
            anchors.rightMargin: 8
            source: AppTheme.currentTheme.icon_sync_record
            running: imgLoading.visible
        }

        AppText {
            id: txtWords
            anchors.left: parent.left
            anchors.leftMargin: 10
            anchors.top: parent.top
            anchors.topMargin: 14
            width: 296
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            font.weight: Font.DemiBold
            elide: Text.ElideRight
            maximumLineCount: 1
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
            text: modelData.titleName
        }

        AppText {
            id: txtComment
            anchors.left: txtWords.left
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 14
            font.pixelSize: AppTheme.currentTheme.font_size_cn_16
            elide: Text.ElideRight
            maximumLineCount: 1
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            text: globalManager.formatCreateTimeToShow(
                      modelData.createTime) + "·" + PenSettings.formatDurationHMS(
                      modelData.duration)
        }

        onRemoved: {
            confirm.open()
            confirm.delIndex = index
        }

        onSelected: {
            recordListManager.currentIndex = index
            PenSettings.pageStack.pushPage(PenSettings.page_record_player)
            PenSettings.pageStack.currentItem.playbackPath = Qt.binding(
                        function () {
                            return modelData.playbackPath
                        })

            if (modelData.playbackPath === "" || !globalManager.fileExists(
                        modelData.playbackPath)) {
                recordListManager.downloadRecordFile(modelData.id)
                PenSettings.pageStack.currentItem.source = modelData.downloadUrl
            } else {
                PenSettings.pageStack.currentItem.source = globalManager.toUrl(
                            modelData.playbackPath)
            }
        }
    }

    ConfirmPopup {
        id: confirm
        btnText: PenTr.delete_
        btnColor: AppTheme.currentTheme.color_base_bg_primary
        btnBgColor: AppTheme.currentTheme.color_red_primary
        contentText: PenTr.delete_record_warning

        property int delIndex: -1

        onClicked: {
            recordListManager.deleteRecordListItem(delIndex)
            pingManager.pingClickEvent(PingDefine.PING_EVENT_RECORD_DEL)
        }
    }

    AlertPopup {
        id: alert
        btnText: PenTr.got_it
    }
}
