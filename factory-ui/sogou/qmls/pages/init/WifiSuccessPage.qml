import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: wifiSuccessPage
    title: PenTr.connect_success
    textScanEnabled: false

    AppText {
        anchors.top: parent.top
        anchors.topMargin: 32
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        text: PenTr.connect_wifi_success
        font.weight: Font.DemiBold
    }

    ButtonPrimary {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        text: PenTr.next_step

        onClicked: {
            PenSettings.pageStack.pushInitPage(PenSettings.page_terms_of_use)
        }
    }

    function resetWifi() {
        wifiManager.disconnectWifi()
        wifiManager.resetWifi()
        wifiManager.cancelWifiConnect()
        wifiManager.changeScanInterval(10, true)
    }

    onPopped: resetWifi()
    onSlidePopped: resetWifi()
}
