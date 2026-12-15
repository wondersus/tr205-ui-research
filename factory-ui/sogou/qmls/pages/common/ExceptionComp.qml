import QtQuick 2.9

import "../../AppUI"
import "../../components"
import "../../translator"

Rectangle {
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    color: AppTheme.currentTheme.color_base_bg_primary

    property alias tips: txtTips.text
    property bool isLoading: false

    Row {
        anchors.centerIn: parent
        spacing: 4

        AppImageBase {
            visible: !isLoading
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_failed
        }

        AppRotationImage {
            visible: isLoading
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_loading_28
        }

        AppText {
            id: txtTips
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            verticalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
        }
    }
}
