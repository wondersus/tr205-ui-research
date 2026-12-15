import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: welcomePage
    leftBarHidden: true
    slidePopEnabled: false
    title: PenTr.active
    flickable.contentHeight: 196
    textScanEnabled: false

    property bool isWelcomePage: true

    AppText {
        anchors.top: parent.top
        anchors.topMargin: 12
        anchors.horizontalCenter: parent.horizontalCenter
        text: PenTr.welcome_use
        font.pixelSize: AppTheme.currentTheme.font_size_cn_24
        font.weight: Font.DemiBold
    }

    AppText {
        anchors.top: parent.top
        anchors.topMargin: 48
        anchors.horizontalCenter: parent.horizontalCenter
        text: PenTr.welcome_active_tips
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
    }

    ButtonPrimary {
        anchors.top: parent.top
        anchors.topMargin: 80
        text: PenTr.connect_wlan_active

        onClicked: {
            PenSettings.pageStack.pushInitPage(PenSettings.page_wifi_active)
        }
    }

    ButtonSecondary {
        id: btnNotActive
        anchors.top: parent.top
        anchors.topMargin: 132
        text: PenTr.cannot_activate

        onClicked: {
            PenSettings.pageStack.pushInitPage(PenSettings.page_skip_active)
        }
    }

    Component.onCompleted: {
        wifiManager.disconnectWifi()
        wifiManager.resetWifi()
    }
}
