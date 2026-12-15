import QtQuick 2.9

import "../AppUI"
import "../pages/common"
import "../settings"

Item {
    Connections {
        target: configManager
        ignoreUnknownSignals: true

        onCurrentThemeChanged: {

            //AppTheme.changeCurrentTheme()
        }
    }

    Connections {
        target: globalManager
        ignoreUnknownSignals: true

        onShowGlobalPopup: {
            PenSettings.globalPopup.loader.sourceComponent = exceptionComp
            PenSettings.globalPopup.loader.item.isLoading = isLoading
            PenSettings.globalPopup.loader.item.tips = text
            PenSettings.globalPopup.open()
        }
    }

    Component {
        id: exceptionComp
        ExceptionComp {}
    }
}
