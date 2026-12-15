import QtQuick 2.9

import "../AppUI"
import "../settings"
import "../popups"
import "../translator"
import "../pages/common"

Item {
    WorkerScript {
        id: btPairedWorker
        source: "btPairedLoader.js"
    }

    WorkerScript {
        id: btOtherWorker
        source: "btOtherLoader.js"
    }

    WorkerScript {
        id: wifiWorker
        source: "wifiLoader.js"
    }

    Connections {
        target: btSourceManager
        ignoreUnknownSignals: true

        onPairedDevListChanged: {
            var msg = {
                "nameList": nameList,
                "addrList": addrList,
                "model": PenSettings.pariedDevListModel
            }

            btPairedWorker.sendMessage(msg)
        }

        onOtherDevListChanged: {
            var msg = {
                "nameList": nameList,
                "addrList": addrList,
                "signalList": signalList,
                "model": PenSettings.otherDevListModel
            }

            btOtherWorker.sendMessage(msg)
        }
    }

    Connections {
        target: wifiManager
        ignoreUnknownSignals: true

        onWifiListChanged: {
            var msg = {
                "ssidList": ssidList,
                "typeList": typeList,
                "signalList": signalList,
                "savedList": savedList,
                "savedModel": PenSettings.savedWifiListModel,
                "otherModel": PenSettings.otherWifiListModel,
                "allModel": PenSettings.allWifiListModel
            }

            wifiWorker.sendMessage(msg)
        }

        onWifiPasswdWrong: {
            alert.contentText = PenTr.wifi_pwd_error
            alert.open()
        }

        onWifiConnected: {
            if (result != 0) {
                alert.contentText = PenTr.connect_net_error
                alert.open()
                return
            }
        }
    }

    Connections {
        target: recordManager
        ignoreUnknownSignals: true

        onShunDownRecordStopped: {
            devManager.sysPowerOff()
            PenSettings.globalPopup.loader.sourceComponent = exceptionComp
            PenSettings.globalPopup.loader.item.isLoading = true
            PenSettings.globalPopup.loader.item.tips = PenTr.shutting_down
            PenSettings.globalPopup.open()
        }
    }

    Connections {
        target: devManager
        ignoreUnknownSignals: true

        onCameraOpened: {
            PenSettings.pageStack.startPushDicPage()

            if (recorderManager.isRecording || AppSettings.isPopupShow) {
                return
            }

            var dicMainpage = stack.find(function (item, index) {
                return item.isDicMainPage
            })

            if (dicMainpage !== null) {
                return
            }

            var curItem = stack.currentItem
            if (!curItem.textScanEnabled) {
                return
            }

            PenSettings.pageStack.pushDictionaryMainPage()
        }

        onScrOpened: {
            var resultItem = PenSettings.pageStack.find(function (item, index) {
                return item.isWifiSettingPage
            })

            if (resultItem !== null) {
                wifiManager.changeScanInterval(10, true)
            }
        }

        onVolUp: {
            if (!PenSettings.showVolumeSlider) {
                return
            }

            volumeSlider.visible = true
            volumeSlider.resetTimer()
        }

        onVolDown: {
            if (!PenSettings.showVolumeSlider) {
                return
            }

            volumeSlider.visible = true
            volumeSlider.resetTimer()
        }

        onPowerOff: {
            PenSettings.globalPopup.loader.sourceComponent = shutdownComp
            PenSettings.globalPopup.loader.item.shutDownTips = PenTr.shutting_down
            PenSettings.globalPopup.open()
        }

        onLowPowerShutDown: {
            if (recordManager.isRecording()) {
                recordManager.shunDownStopRecord()
            } else {
                devManager.sysPowerOff()
                PenSettings.globalPopup.loader.sourceComponent = exceptionComp
                PenSettings.globalPopup.loader.item.isLoading = true
                PenSettings.globalPopup.loader.item.tips = PenTr.low_power_shut_down
                PenSettings.globalPopup.open()
            }
        }

        onTemperatureShutDown: {
            if (recordManager.isRecording()) {
                recordManager.shunDownStopRecord()
            } else {
                devManager.sysPowerOff()
                PenSettings.globalPopup.loader.sourceComponent = exceptionComp
                PenSettings.globalPopup.loader.item.isLoading = true
                PenSettings.globalPopup.loader.item.tips = PenTr.shutting_down
                PenSettings.globalPopup.open()
            }
        }

        onLowPowerWarning: {
            alert.contentText = PenTr.lowPowerWarningTips(percent)
            alert.open()
        }

        onIsSampleChecked: {
            PenSettings.isSampleMachine = isSample
        }
    }

    Connections {
        target: updateManager
        ignoreUnknownSignals: true

        onNewVersionDetected: {
            var resultItem = PenSettings.pageStack.find(function (item, index) {
                return item.isUpgradeVersionPage
            })

            if (resultItem !== null) {
                return
            }

            if (updateManager.isLatestVersion) {
                return
            }

            if (forceupdate) {
                PenSettings.globalPopup.loader.sourceComponent = forceupdateComp
                PenSettings.globalPopup.open()
            } else {
                if (globalManager.ignoreNewVersion)
                    return

                globalManager.ignoreNewVersion = true
                confirmEx.open()
            }
        }
    }

    Connections {
        target: recDownloadManager
        ignoreUnknownSignals: true

        onStorgeNotEnough: {
            alert.contentText = PenTr.disk_can_not_enough
            alert.open()
        }
    }

    ConfirmPopupEx {
        id: confirmEx
        leftBtnText: PenTr.update_now
        leftBtnColor: AppTheme.currentTheme.color_cyan_primary
        leftBtnBgColor: AppTheme.currentTheme.color_cyan_secondary
        rightBtnText: PenTr.update_more_content
        contentText: PenTr.find_new_version_tips

        onLeftBtnClicked: {
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_upgrade_version)
            PenSettings.pageStack.currentItem.downloadVersion()
        }

        onRightBtnClicked: {
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_upgrade_version)
            PenSettings.pageStack.currentItem.toUpdatePage()
        }
    }

    AlertPopup {
        id: alert
        btnText: PenTr.got_it
    }

    Component {
        id: shutdownComp
        ShutdownComp {}
    }

    Component {
        id: exceptionComp
        ExceptionComp {}
    }

    Component {
        id: forceupdateComp
        ForceUpdateComp {}
    }
}
