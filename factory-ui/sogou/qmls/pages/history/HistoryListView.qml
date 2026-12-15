import QtQuick 2.9

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppListView {
    id: bookListView
    spacing: 4
    leftMargin: 2
    rightMargin: 2

    header: Item {
        width: parent.width
        height: 8
    }

    footer: Item {
        width: parent.width
        height: 16
    }

    delegate: SlideDeleteRow {
        id: slideRow
        slideWidth: 232

        AppText {
            id: txtWords
            anchors.left: parent.left
            anchors.leftMargin: 10
            width: Math.min(textWidth + 16, 296)
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            font.weight: Font.DemiBold
            font.family: "Gilroy"
            elide: Text.ElideRight
            maximumLineCount: 1
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
            text: modelData.display
        }

        AppText {
            id: txtComment
            anchors.left: txtWords.right
            anchors.right: parent.right
            anchors.rightMargin: 10
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_cn_16
            font.family: "Gilroy"
            elide: Text.ElideRight
            maximumLineCount: 1
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            text: modelData.content
        }

        slideItem: Item {
            anchors.left: parent.left
            anchors.leftMargin: 4
            anchors.right: parent.right
            width: slideRow.slideWidth
            height: parent.height

            Row {
                anchors.fill: parent
                spacing: 4

                DeleteButton {
                    width: 112
                    height: parent.height
                    text: PenTr.delete_one
                    onClicked: {
                        historyManager.deleteListItem(index)
                    }
                }

                DeleteButton {
                    width: 112
                    height: parent.height
                    text: PenTr.clear_all
                    onClicked: {
                        confirm.open()
                    }
                }
            }
        }

        onSelected: {
            PenSettings.pageStack.pushDictionaryPage(modelData.display,
                                                     modelData.display,
                                                     modelData.description,
                                                     false)
        }
    }

    ConfirmPopup {
        id: confirm
        btnText: PenTr.clear_all
        btnColor: AppTheme.currentTheme.color_base_bg_primary
        btnBgColor: AppTheme.currentTheme.color_red_primary
        contentText: PenTr.clear_all_history_warning

        onClicked: historyManager.clearList()
    }
}
