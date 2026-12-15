import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: welcomePage
    title: PenTr.login_account
    textScanEnabled: false

    AppText {
        anchors.top: parent.top
        anchors.topMargin: 7
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: PenTr.login_after_open_cloud_space
    }

    ButtonPrimary {
        anchors.top: parent.top
        anchors.topMargin: 34
        text: PenTr.login_right_now

        onClicked: {
            globalManager.openLoginMode()
        }
    }

    ButtonSecondary {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        text: PenTr.login_not_now

        onClicked: {
            configManager.activeParam = 1
            PenSettings.pageStack.popMainPage()
        }
    }

    Connections {
        target: globalManager
        ignoreUnknownSignals: true

        onLoginSuccessed: {
            configManager.activeParam = 1
            PenSettings.pageStack.pushInitPage(PenSettings.page_active_success)
        }
    }
}
