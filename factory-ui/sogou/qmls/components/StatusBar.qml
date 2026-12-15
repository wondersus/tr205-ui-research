import QtQuick 2.9

import "../AppUI"
import "../components"
import "../settings"

Item {
    id: statusBar
    width: AppTheme.currentTheme.var_status_bar_width
    height: AppTheme.currentTheme.var_status_bar_height

    Rectangle {
        anchors.fill: parent
        color: AppTheme.currentTheme.color_base_bg_primary
    }

    Row {
        anchors.right: rowBattery.left
        anchors.rightMargin: 4
        anchors.verticalCenter: parent.verticalCenter
        spacing: 4
        layoutDirection: Qt.RightToLeft

        AppImageBase {
            visible: configManager.isWifiOn
            anchors.verticalCenter: parent.verticalCenter
            source: globalManager.netAvailable ? AppTheme.currentTheme.getStatusWifiLevelIcon(
                                                     globalManager.wifiLevel) : (wifiManager.connectSsid !== "" ? AppTheme.currentTheme.icon_wifi_no_net : AppTheme.currentTheme.icon_wifi_no_connect)
        }

        AppImageBase {
            visible: configManager.isBtOn
            anchors.verticalCenter: parent.verticalCenter
            source: btSourceManager.connectAddr !== "" ? AppTheme.currentTheme.icon_bluetooth_linked : AppTheme.currentTheme.icon_bluetooth
        }

        AppImageBase {
            visible: globalManager.isHeadsetMode
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_headset
        }

        AppImageBase {
            visible: globalManager.isUsbDiskMode
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_usb_flash_disk_mode
        }
    }

    Row {
        id: rowBattery
        anchors.right: parent.right
        anchors.rightMargin: 6
        anchors.verticalCenter: parent.verticalCenter
        spacing: 2
        layoutDirection: Qt.RightToLeft

        AppImageBase {
            id: imgBorder
            visible: globalManager.isBatCharging
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_battery_charging
        }

        AppImageBase {
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_battery_border

            BatteryProgressBar {
                visible: globalManager.batPercent > 2
                anchors.left: parent.left
                anchors.leftMargin: 2
                anchors.verticalCenter: parent.verticalCenter
                value: globalManager.batPercent / 100
            }
        }

        AppText {
            visible: configManager.isShowBatPercent
            anchors.verticalCenter: imgBorder.verticalCenter
            anchors.verticalCenterOffset: 1
            font.pixelSize: 14
            font.family: "Gilroy"
            horizontalAlignment: Text.AlignRight
            verticalAlignment: Text.AlignVCenter
            text: globalManager.batPercent + "%"
        }
    }
}
