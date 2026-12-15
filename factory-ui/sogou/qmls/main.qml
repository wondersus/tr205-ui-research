import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9

import "./AppUI"
import "./components"
import "./translator"
import "./popups"
import "./settings"
import "./helpers"
import "./pages/common"

App {
    id: mainWindow

    property alias pageStack: stack

    MainView {
        id: stack
        rotation: configManager.isLeftHand ? 180 : 0
        anchors.centerIn: parent
        initialItem: "qrc:/sogou/qmls/pages/home/HomePage.qml"

        StatusBar {
            id: statusBar
            visible: !AppTheme.isPortrait
            anchors.top: stack.top
            anchors.right: stack.right
            z: stack.z + 1
        }

        Component.onCompleted: {
            PenSettings.pageStack = stack
        }
    }

    VolumeSlider {
        id: volumeSlider
        z: stack.z + 50

        Component.onCompleted: {
            PenSettings.volumeSlider = volumeSlider
        }
    }

    ConfigHelper {}
    DeviceHelper {}
    LoginHelper {}

    Component {
        id: noSnComp
        NoSnComp {}
    }

    // 全局最顶层的popup
    GlobalPopup {
        id: globalPopup
        z: stack.z + 100

        Component.onCompleted: {
            PenSettings.globalPopup = globalPopup
        }
    }

    function asyncPreloadPages() {
        var component = Qt.createComponent(
                    Qt.resolvedUrl(
                        "qrc:/sogou/qmls/pages/dictionary/DictionaryMainPage.qml"),
                    Component.Asynchronous)
        component.destroy()

        component = Qt.createComponent(
                    Qt.resolvedUrl(
                        "qrc:/sogou/qmls/pages/translation/DialogueTransPage.qml"),
                    Component.Asynchronous)
        component.destroy()

        component = Qt.createComponent(
                    Qt.resolvedUrl(
                        "qrc:/sogou/qmls/pages/wiki/AskWikiPage.qml"),
                    Component.Asynchronous)
        component.destroy()

        component = Qt.createComponent(
                    Qt.resolvedUrl(
                        "qrc:/sogou/qmls/pages/dictionary/DicEnWordPage.qml"),
                    Component.Asynchronous)
        component.destroy()

        component = Qt.createComponent(
                    Qt.resolvedUrl(
                        "qrc:/sogou/qmls/pages/dictionary/DicEnWordGroup.qml"),
                    Component.Asynchronous)
        component.destroy()

        component = Qt.createComponent(
                    Qt.resolvedUrl(
                        "qrc:/sogou/qmls/pages/spoken/PracticeSpokenPage.qml"),
                    Component.Asynchronous)
        component.destroy()
    }

    Component.onCompleted: {
        asyncPreloadPages()

        if (configManager.isWifiOn) {
            wifiManager.openWifi()
        }

        //AppTheme.changeCurrentTheme()
        if (globalManager.sn === "") {
            globalPopup.loader.sourceComponent = noSnComp
            globalPopup.open()
            return
        }

        if (devManager.isCameraManualParaNotExist()) {

            //TODO
        }

        devManager.setVolume(configManager.volume)
        if (configManager.activeParam > 0) {
            return
        }

        stack.pushInitPage(PenSettings.page_welcome)
    }
}
