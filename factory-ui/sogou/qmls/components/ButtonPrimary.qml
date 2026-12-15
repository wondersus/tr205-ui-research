import QtQuick 2.9

import "../AppUI"

AppButton {
    width: 296
    height: 48
    font.pixelSize: AppTheme.currentTheme.font_size_cn_20
    round: true
    anchors.horizontalCenter: parent.horizontalCenter
    backgroundColor: AppTheme.currentTheme.color_cyan_primary
    textColor: AppTheme.currentTheme.color_elevation_bg_low
}
