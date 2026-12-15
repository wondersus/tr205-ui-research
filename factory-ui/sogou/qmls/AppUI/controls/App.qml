import QtQuick 2.9
import QtQuick.Controls 2.2
import QtQuick.Window 2.0

import "../js/main.js" as MainJs
import "../styles"

ApplicationWindow {
    visible: true
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    minimumWidth: AppTheme.currentTheme.var_screen_width
    minimumHeight: AppTheme.currentTheme.var_screen_height
    maximumWidth: AppTheme.currentTheme.var_screen_width
    maximumHeight: AppTheme.currentTheme.var_screen_height
    color: AppTheme.currentTheme.color_base_bg_primary
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
}
