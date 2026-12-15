import QtQuick 2.9
import com.sogou.PingDefine 1.0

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

    property bool isEnWordsBook: false

    header: Item {
        width: parent.width
        height: 8
    }

    footer: Item {
        width: parent.width
        height: 12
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
                        if (isEnWordsBook) {
                            enWordsManager.deleteItemByIndex(index)
                            pingManager.pingClickEvent(
                                        PingDefine.PING_EVENT_EN_WORDSBOOK_DEL)
                        } else {
                            zhWordsManager.deleteItemByIndex(index)
                            pingManager.pingClickEvent(
                                        PingDefine.PING_EVENT_CN_WORDSBOOK_DEL)
                        }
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
            currentIndex = index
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
        contentText: isEnWordsBook ? PenTr.en_clear_all_words_warning : PenTr.zh_clear_all_words_warning

        onClicked: {
            if (isEnWordsBook) {
                enWordsManager.clearList()
                pingManager.pingClickEvent(
                            PingDefine.PING_EVENT_EN_WORDSBOOK_DEL_ALL)
            } else {
                zhWordsManager.clearList()
                pingManager.pingClickEvent(
                            PingDefine.PING_EVENT_CN_WORDSBOOK_DEL_ALL)
            }
        }
    }
}
