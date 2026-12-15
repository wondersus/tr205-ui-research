import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: bluetoothSettingsPage
    title: PenTr.bluetooth
    flickable.contentHeight: configManager.isBtOn ? (pairedDeviceList.visible ? (pairedDeviceList.height + otherDeviceList.height + 136) : (otherDeviceList.height + 114)) : 142

    property bool isBtSettingsPage: true
    property bool isRefreshing: false

    Component.onCompleted: {
        if (!configManager.isBtOn) {
            return
        }

        isRefreshing = btSourceManager.getScanState()
        if (!isRefreshing) {
            btSourceManager.startScan(13 * 000)
        }

        timer.start()
    }

    Connections {
        target: PenSettings.pageStack
        ignoreUnknownSignals: true

        onCurrentItemChanged: {
            if (PenSettings.pageStack.currentItem.isBtSettingsPage) {
                return
            }

            if (bluetoothSettingsPage.visible && timer.running) {
                timer.stop()
            }
        }
    }

    Connections {
        target: btSourceManager
        ignoreUnknownSignals: true

        onSourceOpened: {
            if (result) {
                timer.start()
            }
        }

        onRefreshStarted: {
            isRefreshing = true
        }

        onRefreshStoped: {
            isRefreshing = false
        }

        onSourceConnected: {
            if (!result) {
                alert.contentText = PenTr.connect_fail
                alert.open()
            }
        }
    }

    Timer {
        id: timer
        interval: 15 * 1000
        repeat: true

        onTriggered: {
            isRefreshing = btSourceManager.getScanState()
            if (!isRefreshing) {
                btSourceManager.startScan(13 * 000)
            }
        }
    }

    AppSwitchDelegate {
        id: switchBtn
        anchors.top: parent.top
        anchors.topMargin: 8
        text: PenTr.bluetooth
        checked: configManager.isBtOn
        isLoading: btManager.isBtTurning
        enabled: !btManager.isBtTurning

        onClicked: {
            if (configManager.isBtOn) {
                btManager.closeBt()
            } else {
                btManager.openBt()
                pingManager.pingClickEvent(PingDefine.PING_EVENT_SETTINGS_BT)
            }
        }
    }

    AppText {
        id: txtBtName
        visible: configManager.isBtOn
        anchors.top: switchBtn.bottom
        anchors.topMargin: 8
        anchors.left: parent.left
        anchors.leftMargin: 12
        text: PenTr.bluetooth_name + ": " + btManager.getBtName()
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
    }

    BtDevListView {
        id: pairedDeviceList
        anchors.top: txtBtName.bottom
        anchors.topMargin: 24
        width: parent.width
        height: PenSettings.pariedDevListModel.count * 60 + 26
        isPairedList: true
        visible: configManager.isBtOn
                 && PenSettings.pariedDevListModel.count > 0
        model: PenSettings.pariedDevListModel
        headerTitle: PenTr.my_dev
    }

    BtDevListView {
        id: otherDeviceList
        visible: configManager.isBtOn
        anchors.top: pairedDeviceList.visible ? pairedDeviceList.bottom : txtBtName.bottom
        anchors.topMargin: 24
        width: parent.width
        height: PenSettings.otherDevListModel.count * 60 + 42
        isPairedList: false
        model: PenSettings.otherDevListModel
        headerTitle: PenTr.other_dev
        isScaning: isRefreshing
    }

    AlertPopup {
        id: alert
        btnText: PenTr.got_it
    }
}
