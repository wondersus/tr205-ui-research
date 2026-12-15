import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: askWikiPage
    title: PenTr.ask_wiki

    property bool isStop2Record: false

    Connections {
        target: wikiManager
        ignoreUnknownSignals: true

        onSynthesizeTextDone: {
            if (result === 0) {
                if (recorderManager.state < 6) {
                    return
                }

                player.source = pathUrl
            }
        }
    }

    Connections {
        target: PenSettings.pageStack
        ignoreUnknownSignals: true

        onDepthChanged: {
            player.stop()
        }
    }

    Audio {
        id: player
        autoPlay: true

        onPlaybackStateChanged: {
            if (playbackState === Audio.StoppedState) {
                player.source = ""
            }
        }
    }

    Component.onDestruction: {
        wikiManager.wipeData()
    }

    Loader {
        id: loader
        anchors.fill: parent
        sourceComponent: guideComp
    }

    Component {
        id: guideComp

        GuideComponent {}
    }

    Component {
        id: questionComp

        QuestionComponent {}
    }

    Component {
        id: answerComp

        AnswerComponent {}
    }

    AppImageBase {
        visible: loader.sourceComponent !== questionComp
        anchors.right: parent.right
        anchors.rightMargin: 12
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        source: AppTheme.currentTheme.icon_ask_wiki

        Rectangle {
            id: leftEye
            anchors.left: parent.left
            anchors.leftMargin: 13
            anchors.top: parent.top
            anchors.topMargin: 13
            width: 8
            height: 14
            radius: 4
            color: AppTheme.currentTheme.color_white
        }

        Rectangle {
            id: rightEye
            anchors.right: parent.right
            anchors.rightMargin: 13
            anchors.top: parent.top
            anchors.topMargin: 13
            width: 8
            height: 14
            radius: 4
            color: AppTheme.currentTheme.color_white
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (globalManager.netAvailable) {
                    if (player.playbackState === Audio.PlayingState) {
                        isStop2Record = true
                        player.stop()
                        timer.start()
                    } else {
                        loader.sourceComponent = questionComp
                    }
                } else {
                    connectNetconfirm.open()
                }
            }
        }
    }

    property bool isStart: false

    Timer {
        id: timer
        repeat: false
        interval: 300

        onTriggered: {
            if (isStop2Record) {
                isStop2Record = false
                loader.sourceComponent = questionComp
            }
        }
    }

    ConfirmPopup {
        id: connectNetconfirm
        btnText: PenTr.connect_wlan
        contentText: PenTr.ask_wiki_net_error
        btnColor: AppTheme.currentTheme.color_cyan_primary
        btnBgColor: AppTheme.currentTheme.color_cyan_secondary

        onClicked: {
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_wifi_settings)
        }
    }

    AppToast {
        id: toast
        autoClose: true
        contentText: PenTr.network_weak_tips
    }
}
