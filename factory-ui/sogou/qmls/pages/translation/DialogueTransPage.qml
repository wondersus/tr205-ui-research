import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9

import "../../AppUI"
import "../../popups"
import "../../translator"
import "../../settings"

AppVPage {
    id: transPage

    property bool isTransPage: true

    Connections {
        target: dialogueLangManager
        ignoreUnknownSignals: true

        onTargetLangCodeChanged: {
            guide.textTarget = PenTr.speak + dialogueLangManager.targetLangName
            guide.open()
        }
    }

    Connections {
        target: PenSettings.pageStack
        ignoreUnknownSignals: true

        onDepthChanged: {
            player.stop()
        }
    }

    SwipeView {
        id: swipeView
        anchors.fill: parent

        DialoguePage {}
        LanguagePage {}
    }

    PageIndicator {
        id: indicator
        height: 11
        padding: 0
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        count: swipeView.count
        currentIndex: swipeView.currentIndex

        background: Rectangle {
            anchors.fill: parent
            color: "transparent"
        }

        delegate: Rectangle {
            width: 10
            height: 3
            radius: 1.5
            color: index === indicator.currentIndex ? AppTheme.currentTheme.color_gray_contrast_stronger_glow : AppTheme.currentTheme.color_elevation_bg_high

            Behavior on color {
                ColorAnimation {
                    duration: 200
                }
            }
        }
    }

    AppIconButton {
        width: 40
        height: 40
        anchors.top: parent.top
        anchors.right: parent.right
        source: AppTheme.currentTheme.icon_clear_all_with_cycle

        onClicked: {
            dialogueTransManager.wipeData()
            devManager.setVolumeEnabled(true)
            devManager.setScrBrightTimeTimerEnabled(true)
            player.stop()
            PenSettings.pageStack.pop()
        }
    }

    Audio {
        id: player
        autoPlay: true
    }

    ConfirmVPopup {
        id: confirmNet
        btnText: PenTr.connect_wlan
        btnColor: AppTheme.currentTheme.color_cyan_primary
        btnBgColor: AppTheme.currentTheme.color_cyan_secondary

        contentText: PenTr.trans_net_error_tips
        onClicked: {
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_wifi_settings)
        }
    }

    GuideVPopup {
        id: guide
        textTarget: PenTr.speak_english
    }

    DialogueShowPopup {
        id: showPopup
    }

    Component.onCompleted: {
        if (configManager.isTransNeedGuide) {
            configManager.isTransNeedGuide = false
            guide.open()
        }
    }
}
