pragma Singleton

import QtQuick 2.9
import QtQuick.Window 2.2

QtObject {
    id: theme
    readonly property string platform: Qt.platform.os
    property bool isPortrait: false

    readonly property AppThemeBase themeLight: AppThemeLight {}
    readonly property AppThemeBase themeDark: AppThemeDark {}
    property AppThemeBase currentTheme: themeDark

    //    function changeCurrentTheme() {
    //        console.info("currentTheme: ",
    //                     configManager.currentTheme === 0 ? "THEME_DARK" : "THEME_LIGHT")
    //        if (configManager.currentTheme === 0) {
    //            currentTheme = themeDark
    //        } else {
    //            currentTheme = themeLight
    //        }
    //    }
}
