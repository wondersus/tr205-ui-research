import QtQuick 2.9

import "../../AppUI"
import "../../components"
import "../../translator"

Rectangle {
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    color: AppTheme.currentTheme.color_base_bg_primary

    Row {
        anchors.centerIn: parent
        spacing: 4

        AppImageBase {
            anchors.verticalCenter: parent.verticalCenter
            source: AppTheme.currentTheme.icon_failed
        }

        AppText {
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            verticalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
            text: PenTr.no_sn
            wrapMode: Text.Wrap
            width: 296
            maximumLineCount: 2
            elide: Text.ElideRight
        }
    }
}
