import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../translator"
import "../../settings"

Rectangle {
    id: languagePage
    width: AppTheme.currentTheme.var_screen_height
    height: AppTheme.currentTheme.var_screen_width
    color: AppTheme.currentTheme.color_base_bg_primary

    function indexToListPosition() {
        for (var index = 0; index < dialogueLangManager.itemCount; ++index) {
            if (dialogueLangManager.getCodeByIndex(
                        index) === dialogueLangManager.targetLangCode) {
                listView.currentIndex = index
                listView.positionViewAtIndex(index, ListView.Center)
            }
        }
    }

    Component.onCompleted: indexToListPosition()

    Connections {
        target: dialogueLangManager
        ignoreUnknownSignals: true

        onLangInitDone: indexToListPosition()
    }

    AppBorderRectangle {
        anchors {
            top: parent.top
            topMargin: 40
            bottom: parent.bottom
            left: parent.left
            leftMargin: 2
            right: parent.right
            rightMargin: 2
        }

        color: AppTheme.currentTheme.color_elevation_bg_low
        leftBottom: true
        rightBottom: true
        radius: 8

        ListView {
            id: listView
            anchors.fill: parent
            model: dialogueLangManager
            clip: true
            delegate: Item {
                width: 166
                height: 56

                AppRollingText {
                    width: 110
                    height: paintedHeight
                    separatorPixel: 110
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    text: modelData.name
                    horizontalAlignment: Text.AlignLeft
                    opacity: mouseArea.pressed ? 0.4 : 1.0
                    font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                    color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                    font.weight: Font.DemiBold
                }

                AppIcon {
                    anchors.right: parent.right
                    anchors.rightMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    source: AppTheme.currentTheme.icon_select
                    visible: index == listView.currentIndex
                }

                AppHLine {
                    anchors.bottom: parent.bottom
                    color: AppTheme.currentTheme.color_elevation_bg_middle
                }

                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    onClicked: {
                        dialogueLangManager.updateTargetLang(modelData.code)
                        listView.currentIndex = index
                    }
                }
            }
        }
    }

    Item {
        id: langItem
        anchors.top: parent.top
        width: parent.width
        height: 40

        AppImageBase {
            id: imgExchange
            anchors.centerIn: parent
            source: AppTheme.currentTheme.icon_exchange_arrow
        }

        AppText {
            anchors.right: imgExchange.left
            anchors.rightMargin: 4
            anchors.verticalCenter: imgExchange.verticalCenter
            horizontalAlignment: Text.AlignRight
            text: dialogueLangManager.sourceLangName
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
            color: AppTheme.currentTheme.color_red_primary
            opacity: 0.4
            font.weight: Font.DemiBold

            MouseArea {
                anchors.fill: parent
                anchors.topMargin: -10
                anchors.bottomMargin: -10
                anchors.leftMargin: -30
                onClicked: {
                    toast.contentText = PenTr.trans_only_chinese_to_others
                    toast.open()
                }
            }
        }

        AppRollingText {
            width: 50
            height: paintedHeight
            separatorPixel: 50
            anchors.left: imgExchange.right
            anchors.leftMargin: 4
            anchors.verticalCenter: imgExchange.verticalCenter
            horizontalAlignment: Text.AlignLeft
            text: dialogueLangManager.targetLangName
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
            color: AppTheme.currentTheme.color_cyan_primary
            font.weight: Font.DemiBold
        }
    }

    AppVToast {
        id: toast
        autoClose: true

        onVisibleChanged: {
            indicator.visible = !visible
        }
    }
}
