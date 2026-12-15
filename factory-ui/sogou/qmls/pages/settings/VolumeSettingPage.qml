import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: attributeSettingPage
    title: PenTr.volume
    flickable.contentHeight: 256

    onPopped: {
        PenSettings.showVolumeSlider = true
        player.stop()
    }

    onSlidePopped: {
        PenSettings.showVolumeSlider = true
        player.stop()
    }

    AttributeSettingItem {
        id: itemVolume
        anchors.top: parent.top
        anchors.topMargin: 16
        title: PenTr.system_volume
        model: 5
        rightBtnSource: AppTheme.currentTheme.icon_volume_up
        valueColor: AppTheme.currentTheme.color_cyan_primary

        Component.onCompleted: {
            leftBtnSource = Qt.binding(function () {
                return configManager.volume > 0 ? AppTheme.currentTheme.icon_volume_down : AppTheme.currentTheme.icon_volume_mute
            })

            value = Qt.binding(function () {
                return configManager.volume
            })
        }

        onLeftBtnClicked: {
            if (configManager.volume <= 0) {
                devManager.setVolume(0)
            } else {
                devManager.setVolume(configManager.volume - 1)
            }
        }

        onCenterClicked: {
            devManager.setVolume(index + 1)
            console.info("setting_volume", configManager.volume)
        }

        onRightBtnClicked: {
            if (configManager.volume >= 5) {
                devManager.setVolume(5)
            } else {
                devManager.setVolume(configManager.volume + 1)
            }

            console.info("setting_volume", configManager.volume)
        }
    }

    AttributeSettingItem {
        id: itemSpeakingRate
        anchors.top: parent.top
        anchors.topMargin: 120
        title: PenTr.speaking_en_rate
        model: 3
        leftBtnSource: AppTheme.currentTheme.icon_tts_speed_slow_tortoise
        rightBtnSource: AppTheme.currentTheme.icon_tts_speed_fast_rabbit
        valueColor: AppTheme.currentTheme.color_cyan_primary

        Component.onCompleted: {
            value = Qt.binding(function () {
                return configManager.speakingEnRate
            })
        }

        onLeftBtnClicked: {
            if (configManager.speakingEnRate <= 1) {
                configManager.speakingEnRate = 1
            } else {
                configManager.speakingEnRate = configManager.speakingEnRate - 1
            }

            playSampleAudio()
            console.info("setting_speakingEnRate", configManager.speakingEnRate)
        }

        onCenterClicked: {
            configManager.speakingEnRate = index + 1
            playSampleAudio()
            console.info("setting_speakingEnRate", configManager.speakingEnRate)
        }

        onRightBtnClicked: {
            if (configManager.speakingEnRate >= 3) {
                configManager.speakingEnRate = 3
            } else {
                configManager.speakingEnRate = configManager.speakingEnRate + 1
            }

            playSampleAudio()
            console.info("setting_speakingEnRate", configManager.speakingEnRate)
        }
    }

    function playSampleAudio() {
        player.stop()
        player.source = "file:///oem/etc/sogou/speak_rate_" + configManager.speakingEnRate + ".wav"
        player.play()
        pingManager.addSpeakEnRate()
    }

    Audio {
        id: player
    }

    AppText {
        id: txtTips
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.right: parent.right
        anchors.rightMargin: 12
        wrapMode: Text.Wrap
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        lineHeight: 0.8
        text: PenTr.speaking_rate_tips
    }
}
