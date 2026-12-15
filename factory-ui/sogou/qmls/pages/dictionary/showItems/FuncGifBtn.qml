import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../popups"
import "../../../settings"
import "../../../translator"

import com.sogou.PingDefine 1.0

AppButton {
    id: gifBtn
    width: 90
    height: 48
    radius: 24

    property string gifUrl: ""

    signal playSingleWordGif(var url)

    Image {
        cache: false
        anchors.centerIn: parent
        source: "qrc:/sogou/images/ic_text_strokes.png"
    }

    backgroundColor: AppTheme.currentTheme.color_red_secondary

    onClicked: {
        if (globalManager.netAvailable) {
            if (gifUrl != "") {
                gifPopup.open();
            }
            gifBtn.playSingleWordGif(gifUrl);
        } else {
            connectNetconfirm.open()
        }
        pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_PLAY_GIF)
    }

    ConfirmPopup {
        id: connectNetconfirm
        btnText: PenTr.connect_wlan
        contentText: qsTr("笔顺动画需要连接网络才能播放，使用前请您先连接网络。")
        btnColor: AppTheme.currentTheme.color_cyan_primary
        btnBgColor: AppTheme.currentTheme.color_cyan_secondary

        onClicked: {
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_wifi_settings)
        }
    }

    AppPopup {
        id: gifPopup

        AppTextButton {
            id: btnCancel
            width: 80
            height: AppTheme.currentTheme.var_title_bar_height
            anchors.top: parent.top
            anchors.left: parent.left
            font.weight: Font.DemiBold
            text: PenTr.cancel
            horizontalAlignment: Text.AlignLeft

            onClicked: {
                gifPopup.close()
            }
        }

        Loader {
            id: gifLoader
            width: 112
            height: 112
            anchors.centerIn: parent
        }

        onClosed: {
            gifLoader.item.paused = true
            gifLoader.sourceComponent = null
        }

        onOpened: {
            gifLoader.sourceComponent = gifComponent
        }
    }

    Connections {
        target: mainWindow.pageStack

        onStartPushDicPage: {
            if (gifLoader.sourceComponent !== null) {
                gifLoader.item.paused = true
                gifLoader.sourceComponent = null
            }

            if (gifPopup.visible) {
                AppSettings.isPopupShow = false;
                gifPopup.close();
            }

            connectNetconfirm.close();
            AppSettings.isPopupShow = false;
        }
    }

    Component {
        id: gifComponent
         AnimatedImage {
            id: gifImage
            width: 96
            height: 96
            anchors.centerIn: parent
            source: gifUrl
            cache: false


            Component.onCompleted: {
                timeoutTimer.start();
                gifImage.playing = true
            }

            Component.onDestruction: {
                gifImage.paused = true
                gifImage.playing = false
            }

            onStatusChanged: {
                console.log("gif image status change to: " + status);
                if (status == Image.Error) {
                    loadingImage.visible = false
                    tipsText.visible = true
                } else if (status == Image.Loading) {
                    loadingImage.visible = true
                    tipsText.visible = false
                } else if (status == Image.Ready){
                    timeoutTimer.stop();
                    loadingImage.visible = false
                    tipsText.visible = false
                }
            }

            onCurrentFrameChanged: {
                if (currentFrame > 0) {
                    repeatTimer.restart();
                }
            }

            Timer {
                id: repeatTimer
                interval: 1500
                repeat: false

                onTriggered: {
                    if (gifImage.status == Image.Ready) {
                        console.log("gif image replay now.");
                        timeoutTimer.restart();
                        var url = gifImage.source
                        gifImage.source = ""
                        gifImage.source = url
                        gifImage.playing = true
                    }
                }
            }

            Timer {
                id: timeoutTimer
                repeat: false
                interval: 60000

                onTriggered: {
                    if (gifImage.status  !== Image.Ready) {
                        loadingImage.visible = false
                        tipsText.visible = true
                    }
                }
            }

            AppRotationImage {
                id: loadingImage
                visible: true
                anchors.centerIn: parent
                source: AppTheme.currentTheme.icon_loading
                sourceSize: Qt.size(24, 24)
                running: visible
            }

            Rectangle {
                id: tipsText
                width: parent.width
                height: parent.height
                anchors.centerIn: parent
                visible: false
                color: AppTheme.currentTheme.color_base_bg_primary

                Text {
                    anchors.centerIn: parent
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                    font.weight: Font.DemiBold
                    text: qsTr("网络异常")
                }
            }
        }
    }

    Component.onDestruction: {
        if (gifLoader.item != null) {
            gifLoader.item.paused = true
        }
        gifLoader.sourceComponent = null
        gifPopup.close();
    }
}
