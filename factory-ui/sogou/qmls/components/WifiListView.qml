import QtQuick 2.9

import "../AppUI"
import "../popups"
import "../settings"
import "../translator"

AppListView {
    id: wifiListView
    interactive: false
    spacing: 4

    property string headerTitle: ""
    property bool isScaning: false
    property bool isSavedList: false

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
        enabled: wifiManager.connectingSsid === ""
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
            text: ssid
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            font.weight: Font.DemiBold
            elide: Text.ElideRight
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_white
        }

        AppIcon {
            visible: level > 0
            anchors.right: parent.right
            anchors.rightMargin: 10
            anchors.verticalCenter: parent.verticalCenter
            source: level > 0 ? AppTheme.currentTheme.getWifiLevelIcon(
                                    level) : AppTheme.currentTheme.icon_wifi_no_net
        }

        AppIcon {
            visible: type
            anchors.right: parent.right
            anchors.rightMargin: 42
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_wifi_lock
        }

        AppRotationImage {
            visible: (wifiManager.connectingSsid === ssid)
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            anchors.rightMargin: 74
            source: AppTheme.currentTheme.icon_loading
            running: visible
        }

        AppText {
            visible: (wifiManager.connectingSsid === "")
                     && (wifiManager.connectSsid === ssid)
            anchors.right: parent.right
            anchors.rightMargin: 74
            anchors.verticalCenter: parent.verticalCenter
            text: PenTr.connected
            font.pixelSize: AppTheme.currentTheme.font_size_cn_16
            font.weight: Font.DemiBold
            horizontalAlignment: Text.AlignRight
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        }

        onPressAndHold: {
            if (!isSavedList)
                return

            if (wifiManager.connectSsid === ssid) {
                confirm.open()
                confirm.contentText = ssid + PenTr.connected
                confirm.ssid = ssid
                confirm.status = 2
            } else {
                confirm.open()
                confirm.contentText = ssid + PenTr.saved
                confirm.ssid = ssid
                confirm.status = 0
            }
        }

        onClicked: {
            if ((wifiManager.connectSsid === ssid)
                    || (wifiManager.connectingSsid === ssid))
                return

            if (isSavedList) {
                wifiManager.connectSavedWifi(ssid)
            } else {
                if (type) {
                    inputPwdPopup.ssid = ssid
                    inputPwdPopup.open()
                } else {
                    wifiManager.connectWifi(ssid, "")
                }
            }
        }
    }

    KeyboardPopup {
        id: inputPwdPopup
        enterText: PenTr.connect
        placeholderText: PenTr.input_wifi_pwd
        enterEnabled: inputData.length >= 8
        maxLength: 63

        property string ssid: ""

        onEntered: {
            wifiManager.connectWifi(ssid, inputData)
            close()
        }
    }

    ConfirmPopup {
        id: confirm
        btnText: PenTr.ignore_net

        property string ssid: ""
        property int status: 0

        onClicked: {
            wifiManager.ignoreWifi(ssid, status)
        }
    }
}
