import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: attributeSettingPage
    title: PenTr.settings

    property int type: -1
    onTypeChanged: {
        switch (type) {
        case PenSettings.setting_brightness:
            attributeSettingPage.title = PenTr.brightness
            leftButton.source = AppTheme.currentTheme.icon_brightness_dark
            rightButton.source = AppTheme.currentTheme.icon_brightness_light
            rectValue.valueColor = AppTheme.currentTheme.color_yellow_primary
            txtTips.text = PenTr.brightness
            rectValue.value = Qt.binding(function () {
                return configManager.brightness
            })
            break
        default:
            break
        }
    }

    AppText {
        id: txtTips
        anchors {
            bottom: parent.bottom
            bottomMargin: 110
            left: parent.left
            leftMargin: 12
        }
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
    }

    Row {
        anchors {
            bottom: parent.bottom
            bottomMargin: 46
            left: parent.left
            leftMargin: 12
            right: parent.right
            rightMargin: 12
        }
        spacing: 2

        BorderIconButton {
            id: leftButton
            width: 56
            height: 56
            radius: 8
            rightTop: true
            rightBottom: true

            onClicked: {
                switch (type) {
                case PenSettings.setting_brightness:
                    if (configManager.brightness < 0) {
                        devManager.setScrBrightness(0)
                    } else {
                        devManager.setScrBrightness(
                                    configManager.brightness - 1)
                    }

                    console.info("setting_brightness", configManager.brightness)
                    break
                default:
                    break
                }
            }
        }

        Rectangle {
            id: rectValue
            width: 180
            height: 56
            color: AppTheme.currentTheme.color_elevation_bg_low

            property int value: 0
            property color valueColor: AppTheme.currentTheme.color_cyan_primary

            Row {
                anchors.centerIn: parent
                spacing: 1
                Repeater {
                    id: repeater
                    model: 5
                    delegate: Rectangle {
                        width: 150 / repeater.count
                        height: 4
                        color: (index + 1) <= rectValue.value ? rectValue.valueColor : AppTheme.currentTheme.color_elevation_bg_high
                        MouseArea {
                            anchors.fill: parent
                            anchors.topMargin: -25
                            anchors.bottomMargin: -25
                            onClicked: {
                                switch (type) {
                                case PenSettings.setting_brightness:
                                    devManager.setScrBrightness(index + 1)
                                    console.info("setting_brightness",
                                                 configManager.brightness)
                                    break
                                default:
                                    break
                                }
                            }
                        }
                    }
                }
            }
        }

        BorderIconButton {
            id: rightButton
            width: 56
            height: 56
            radius: 8
            leftTop: true
            leftBottom: true

            onClicked: {
                switch (type) {
                case PenSettings.setting_brightness:
                    if (configManager.brightness > 5) {
                        devManager.setScrBrightness(5)
                    } else {
                        devManager.setScrBrightness(
                                    configManager.brightness + 1)
                    }

                    console.info("setting_brightness", configManager.brightness)
                    break
                default:
                    break
                }
            }
        }
    }
}
