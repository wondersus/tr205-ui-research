import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: wifiListPage
    title: "WLAN"
    flickable.contentHeight: configManager.isWifiOn ? (savedWifiList.visible ? (savedWifiList.height + otherWifiList.height + 116) : (otherWifiList.height + 90)) : 142

    readonly property bool isWifiSettingPage: true

    AppSwitchDelegate {
        id: switchBtn
        anchors.top: parent.top
        anchors.topMargin: 8
        text: "WLAN"
        checked: configManager.isWifiOn
        isLoading: wifiManager.isTurning
        enabled: !wifiManager.isTurning

        onClicked: {
            if (configManager.isWifiOn) {
                wifiManager.closeWifi()
            } else {
                wifiManager.openWifi()
            }
        }
    }

    Connections {
        target: wifiManager
        ignoreUnknownSignals: true

        onWifiOpened: {
            if (result) {
                wifiManager.changeScanInterval(10, true)
            }
        }

        onRedirectWeb: {
            wifiManager.ignoreWifi(wifiManager.connectSsid, 2)
            wifiManager.reScanWifi()
            toast.open()
        }
    }

    WifiListView {
        id: savedWifiList
        anchors.top: switchBtn.bottom
        anchors.topMargin: 16
        width: parent.width
        height: PenSettings.savedWifiListModel.count * 60 + 26
        isSavedList: true
        visible: configManager.isWifiOn
                 && PenSettings.savedWifiListModel.count > 0
        model: PenSettings.savedWifiListModel
        headerTitle: PenTr.my_net
    }

    WifiListView {
        id: otherWifiList
        visible: configManager.isWifiOn
        anchors.top: savedWifiList.visible ? savedWifiList.bottom : switchBtn.bottom
        anchors.topMargin: 24
        width: parent.width
        height: PenSettings.otherWifiListModel.count * 60 + 42
        isSavedList: false
        model: PenSettings.otherWifiListModel
        headerTitle: PenTr.other_net
        isScaning: wifiManager.isScaning
    }

    Component.onCompleted: {
        wifiManager.changeScanInterval(10, true)
    }

    onPopped: {
        wifiManager.cancelWifiConnect()
        wifiManager.changeScanInterval(5 * 60, false)
    }

    onSlidePopped: {
        wifiManager.cancelWifiConnect()
        wifiManager.changeScanInterval(5 * 60, false)
    }

    AppToast {
        id: toast
        autoClose: true
        contentText: PenTr.connect_net_ess_wifi
    }
}
