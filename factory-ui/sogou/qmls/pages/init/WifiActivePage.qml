import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: wifiListPage
    title: PenTr.connect_wlan
    flickable.contentHeight: wifiList.height + 24
    textScanEnabled: false

    WifiListView {
        id: wifiList
        visible: configManager.isWifiOn
        anchors.top: parent.top
        anchors.topMargin: 16
        width: parent.width
        height: PenSettings.allWifiListModel.count * 60 + 42
        isSavedList: false
        model: PenSettings.allWifiListModel
        headerTitle: PenTr.select_net
        isScaning: wifiManager.isScaning
    }

    Connections {
        target: wifiManager
        ignoreUnknownSignals: true

        onWifiConnected: {
            if (result === 0) {
                wifiManager.changeScanInterval(60, false)
            }
        }

        onRedirectWeb: {
            wifiManager.ignoreWifi(wifiManager.connectSsid, 2)
            wifiManager.reScanWifi()
            toast.open()
        }
    }

    Connections {
        target: globalManager
        ignoreUnknownSignals: true

        onNetAvailableChanged: {
            if (netAvailable) {
                PenSettings.pageStack.pushInitPage(
                            PenSettings.page_wifi_success)
            }
        }
    }

    Component.onCompleted: {
        wifiManager.changeScanInterval(10, true)
    }

    onPopped: {
        wifiManager.disconnectWifi()
        wifiManager.resetWifi()
        wifiManager.cancelWifiConnect()
        wifiManager.changeScanInterval(5 * 60, false)
    }

    onSlidePopped: {
        wifiManager.disconnectWifi()
        wifiManager.resetWifi()
        wifiManager.cancelWifiConnect()
        wifiManager.changeScanInterval(5 * 60, false)
    }

    AppToast {
        id: toast
        autoClose: true
        contentText: PenTr.connect_net_ess_wifi
    }
}
