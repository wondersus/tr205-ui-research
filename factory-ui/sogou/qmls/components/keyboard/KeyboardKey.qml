import QtQuick 2.9
import "../../AppUI"

Item {
    id: control
    width: 48
    height: 44

    property alias text: txtKey.text
    property alias textColor: txtKey.color
    property alias font: txtKey.font
    property alias source: imageKey.source
    property alias imgVisible: imageKey.visible
    property alias btnEnabled: mouseArea.enabled
    property color backgroundColor: AppTheme.currentTheme.color_elevation_bg_low
    signal clicked

    z: mouseArea.pressed ? 1 : 0
    scale: mouseArea.pressed ? AppTheme.currentTheme.var_keyboard_cell_scale : 1.0
    Behavior on scale {
        ScaleAnimator {
            duration: AppTheme.currentTheme.var_animation_duration
        }
    }

    Rectangle {
        anchors.fill: parent
        color: mouseArea.pressed ? AppTheme.currentTheme.color_elevation_bg_high : backgroundColor
        radius: 8
    }

    AppText {
        id: txtKey
        visible: !imageKey.visible
        anchors.centerIn: parent
        font.pixelSize: AppTheme.currentTheme.font_size_cn_22
        font.weight: Font.DemiBold
        font.family: "Gilroy"
        color: btnEnabled ? AppTheme.currentTheme.color_gray_contrast_strongest_light : AppTheme.currentTheme.color_gray_contrast_strong_dark
    }

    AppImageBase {
        id: imageKey
        visible: false
        anchors.centerIn: parent
        opacity: btnEnabled ? 1.0 : 0.4
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent

        onClicked: {
            control.clicked()
        }
    }
}
