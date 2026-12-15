import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../popups"
import "../../translator"

AppFlickablePage {
    id: userProtocolPage
    title: PenTr.terms_of_use
    flickable.contentHeight: 292
    textScanEnabled: false

    Column {
        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 4

        SimpleRow {
            title: PenTr.user_protocal

            onClicked: {
                PenSettings.pageStack.pushCommonPage(
                            PenSettings.page_user_protocol)
                PenSettings.pageStack.currentItem.textScanEnabled = false
            }
        }

        SimpleRow {
            title: PenTr.privacy_policy

            onClicked: {
                PenSettings.pageStack.pushCommonPage(
                            PenSettings.page_privacy_policy)
                PenSettings.pageStack.currentItem.textScanEnabled = false
            }
        }

        SimpleRow {
            title: PenTr.children_protection_policy
            maxWidth: 240

            onClicked: {
                PenSettings.pageStack.pushCommonPage(
                            PenSettings.page_protection_policy)
                PenSettings.pageStack.currentItem.textScanEnabled = false
            }
        }
    }

    AppCheckBoxEx {
        id: cbReadAgree
        anchors.top: parent.top
        anchors.topMargin: 196
        anchors.left: parent.left
        anchors.leftMargin: 12
        text: PenTr.agree_user_agreement
    }

    ButtonPrimary {
        anchors.top: parent.top
        anchors.topMargin: 232
        text: PenTr.next_step
        visible: cbReadAgree.checked

        onClicked: {
            PenSettings.pageStack.pushInitPage(PenSettings.page_login)
        }
    }

    ButtonSecondary {
        anchors.top: parent.top
        anchors.topMargin: 232
        text: PenTr.next_step
        visible: !cbReadAgree.checked
        textColor: AppTheme.currentTheme.color_elevation_bg_high

        onClicked: {
            alert.open()
        }
    }

    AlertPopup {
        id: alert
        btnText: PenTr.got_it
        contentText: PenTr.cannot_agree_agreement
    }
}
