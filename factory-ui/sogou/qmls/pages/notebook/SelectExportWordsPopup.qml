import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppDrawer {
    id: control
    interactive: false
    property bool isEnWordsBook: false

    onOpened: {
        if (isEnWordsBook) {
            enWordsManager.initList()
        } else {
            zhWordsManager.initList()
        }
    }

    onClosed: {
        if (isEnWordsBook) {
            enWordsManager.wipeData()
        } else {
            zhWordsManager.wipeData()
        }
    }

    Connections {
        enabled: control.visible
        target: zhWordsManager
        ignoreUnknownSignals: true

        onWordsListExported: {
            imgLoading.visible = false
            control.close()

            if (status) {
                alert.open()
            } else {
                toast.contentText = PenTr.export_fail
                toast.open()
            }
        }
    }

    Connections {
        enabled: control.visible
        target: enWordsManager
        ignoreUnknownSignals: true

        onWordsListExported: {
            imgLoading.visible = false
            control.close()

            if (status) {
                alert.open()
            } else {
                toast.contentText = PenTr.export_fail
                toast.open()
            }
        }
    }

    AppTextButton {
        id: btnCancel
        width: 80
        height: AppTheme.currentTheme.var_title_bar_height
        anchors.top: parent.top
        anchors.left: parent.left
        font.weight: Font.DemiBold
        text: PenTr.cancel
        horizontalAlignment: Text.AlignLeft

        onClicked: {
            control.close()
        }
    }

    AppTextButton {
        id: btnExport
        visible: !imgLoading.visible
        width: 80
        height: AppTheme.currentTheme.var_title_bar_height
        anchors.top: parent.top
        anchors.right: parent.right
        font.weight: Font.DemiBold
        text: PenTr.export_
        horizontalAlignment: Text.AlignRight
        textColor: AppTheme.currentTheme.color_cyan_primary

        onClicked: {
            if (isEnWordsBook) {
                if (enWordsManager.getUserExportWordsNum() === 0) {
                    toast.contentText = PenTr.export_empty
                    toast.open()
                    return
                }
            } else {
                if (zhWordsManager.getUserExportWordsNum() === 0) {
                    toast.contentText = PenTr.export_empty
                    toast.open()
                    return
                }
            }

            imgLoading.visible = true
            if (isEnWordsBook) {
                enWordsManager.exportWordsList()
            } else {
                zhWordsManager.exportWordsList()
            }
        }
    }

    AppRotationImage {
        id: imgLoading
        visible: false
        anchors.right: parent.right
        anchors.rightMargin: 6
        anchors.verticalCenter: btnCancel.verticalCenter
        source: AppTheme.currentTheme.icon_loading
        sourceSize: Qt.size(20, 20)
    }

    AppListView {
        id: bookListView
        anchors.fill: parent
        anchors.topMargin: 28
        spacing: 4
        leftMargin: 2
        rightMargin: 2
        model: isEnWordsBook ? enWordsManager : zhWordsManager

        header: Item {
            width: parent.width
            height: 8
        }

        footer: Item {
            width: parent.width
            height: 4
        }

        delegate: AppSimpleRow {
            AppIcon {
                anchors.left: parent.left
                anchors.leftMargin: 10
                anchors.verticalCenter: parent.verticalCenter
                source: AppTheme.currentTheme.icon_checkbox_unchecked

                AppIcon {
                    visible: modelData.checked
                    source: AppTheme.currentTheme.icon_checkbox_checked
                }
            }

            AppText {
                id: txtWords
                anchors.left: parent.left
                anchors.leftMargin: 46
                width: Math.min(textWidth + 16, 260)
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

            onClicked: {
                modelData.checked = !modelData.checked
            }
        }
    }

    LongAlertPopup {
        id: alert
        btnText: PenTr.got_it
        contentText: isEnWordsBook ? PenTr.export_en_success : PenTr.export_zh_success
        interactive: false
        iconVisable: false

        onClosed: {

            //            PenSettings.pageStack.popToNewWordsBookPage();
        }

        onClicked: {

            //            PenSettings.pageStack.popToNewWordsBookPage();
        }
    }

    AppToast {
        id: toast
        autoClose: true
    }
}
