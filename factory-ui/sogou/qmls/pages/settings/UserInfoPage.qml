import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: userInfoPage
    title: PenTr.account
    flickable.contentHeight: configManager.userName !== "" ? 356 : 276

    AppRoundImage {
        id: imgAvatar
        anchors {
            top: parent.top
            topMargin: 16
            left: parent.left
            leftMargin: 12
        }
        source: configManager.avatarUrl
                === "" ? AppTheme.currentTheme.icon_default_avatar : configManager.avatarUrl
        sourceSize: Qt.size(56, 56)

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (configManager.userName !== "") {
                    return
                }

                if (globalManager.netAvailable) {
                    globalManager.openLoginMode()
                } else {
                    confirmNet.open()
                }
            }
        }
    }

    AppText {
        id: txtUserName
        visible: configManager.userName !== ""
        anchors.left: parent.left
        anchors.leftMargin: 80
        anchors.verticalCenter: imgAvatar.verticalCenter
        width: 150
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        horizontalAlignment: Text.AlignLeft
        font.weight: Font.DemiBold
        text: accountManager.secUserName
    }

    AppTextButton {
        visible: !txtUserName.visible
        anchors.left: parent.left
        anchors.leftMargin: 80
        leftPadding: 0
        anchors.verticalCenter: imgAvatar.verticalCenter
        horizontalAlignment: Text.AlignLeft
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        text: PenTr.login
        font.weight: Font.DemiBold
        onClicked: {
            if (globalManager.netAvailable) {
                globalManager.openLoginMode()
            } else {
                confirmNet.open()
            }
        }
    }

    Column {
        anchors.top: parent.top
        anchors.topMargin: 88
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 4

        SimpleRow {
            title: PenTr.user_protocal

            onClicked: {
                PenSettings.pageStack.pushCommonPage(
                            PenSettings.page_user_protocol)
            }
        }

        SimpleRow {
            title: PenTr.privacy_policy

            onClicked: {
                PenSettings.pageStack.pushCommonPage(
                            PenSettings.page_privacy_policy)
            }
        }

        SimpleRow {
            title: PenTr.children_protection_policy
            maxWidth: 240

            onClicked: {
                PenSettings.pageStack.pushCommonPage(
                            PenSettings.page_protection_policy)
            }
        }
    }

    ButtonSecondary {
        visible: configManager.userName !== ""
        width: 316
        height: 56
        radius: 8
        round: false
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        text: PenTr.loginout
        textColor: AppTheme.currentTheme.color_red_primary
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_low

        onClicked: {
            confirm.open()
        }
    }

    AlertPopup {
        id: alert
        btnText: PenTr.got_it
        contentText: PenTr.file_has_synchronize
    }

    ConfirmPopup {
        id: confirm
        btnText: PenTr.exit
        btnColor: AppTheme.currentTheme.color_base_bg_primary
        btnBgColor: AppTheme.currentTheme.color_red_primary
        contentText: PenTr.sure_to_loginout

        onClicked: {
            if (recDownloadManager.isDownloading()
                    || recUploadManager.isUploading()) {
                alert.open()
            } else {
                accountManager.userCheckout()
            }
        }
    }

    ConfirmPopup {
        id: confirmNet
        btnText: PenTr.connect_wlan
        contentText: PenTr.net_error
        btnColor: AppTheme.currentTheme.color_cyan_primary
        btnBgColor: AppTheme.currentTheme.color_cyan_secondary

        onClicked: {
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_wifi_settings)
        }
    }
}
