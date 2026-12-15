import QtQuick 2.9

import "../AppUI"
import "../popups"
import "../translator"

AppListView {
    id: btDevListView
    interactive: false
    spacing: 4

    property string headerTitle: ""
    property bool isScaning: false
    property bool isPairedList: false

    header: Item {
        width: parent.width
        height: 30

        AppText {
            id: txtSelectNet
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.leftMargin: 12
            text: headerTitle
            font.pixelSize: AppTheme.currentTheme.font_size_cn_16
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        }

        AppRotationImage {
            visible: isScaning
            anchors.verticalCenter: txtSelectNet.verticalCenter
            anchors.left: txtSelectNet.right
            anchors.leftMargin: 2
            source: AppTheme.currentTheme.icon_loading
            sourceSize: Qt.size(20, 20)
            running: visible
        }
    }

    delegate: MouseArea {
        enabled: btSourceManager.connectingAddr === ""
        width: AppTheme.currentTheme.var_list_cell_width
        height: AppTheme.currentTheme.var_list_cell_height
        anchors.horizontalCenter: parent.horizontalCenter

        Rectangle {
            anchors.fill: parent
            color: AppTheme.currentTheme.color_elevation_bg_low
            opacity: parent.pressed ? 0.4 : 1.0
            radius: 8
        }

        AppText {
            anchors.left: parent.left
            anchors.leftMargin: 10
            anchors.verticalCenter: parent.verticalCenter
            width: 166
            text: name
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            font.weight: Font.DemiBold
            elide: Text.ElideRight
            maximumLineCount: 1
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_white
        }

        AppRotationImage {
            id: imgLoading
            visible: btSourceManager.connectingAddr === addr
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            anchors.rightMargin: 10
            source: AppTheme.currentTheme.icon_loading
            running: visible
        }

        AppText {
            visible: !imgLoading.visible && isPairedList
            anchors.right: parent.right
            anchors.rightMargin: 10
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            font.weight: Font.DemiBold
            horizontalAlignment: Text.AlignRight
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            text: btSourceManager.connectingAddr === ""
                  && btSourceManager.connectAddr === addr ? PenTr.connected : PenTr.not_connect
        }

        onPressAndHold: {
            if (!isPairedList)
                return

            if (btSourceManager.connectAddr === addr) {
                confirmEx.open()
                confirmEx.contentText = name + PenTr.connected
                confirmEx.addr = addr
            } else {
                confirm.open()
                confirm.contentText = name + PenTr.saved
                confirm.addr = addr
            }
        }

        onClicked: {
            if ((btSourceManager.connectAddr === addr)
                    || (btSourceManager.connectingAddr === addr))
                return

            btSourceManager.connectSource(addr, name)
        }
    }

    ConfirmPopup {
        id: confirm
        btnText: PenTr.ignore_dev

        property string addr: ""

        onClicked: {
            btSourceManager.ignoreSource(addr, 0)
        }
    }

    ConfirmPopupEx {
        id: confirmEx
        leftBtnText: PenTr.diaconnect
        rightBtnText: PenTr.ignore_dev

        property string addr: ""

        onLeftBtnClicked: {
            btSourceManager.disconnectSource(addr)
        }

        onRightBtnClicked: {
            btSourceManager.ignoreSource(addr, 1)
        }
    }
}
