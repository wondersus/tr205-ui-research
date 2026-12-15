import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.TypeDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: upgradeVersionPage
    title: PenTr.upgrade_version
    flickable.contentHeight: isCheckVersion ? 142 : 210 + txtContent.textHeight
    textScanEnabled: false

    property bool isUpgradeVersionPage: true
    property bool isCheckVersion: true

    function downloadVersion() {
        toUpdatePage()

        if (!globalManager.netAvailable) {
            alert.contentText = PenTr.net_error
            alert.open()
            return
        }

        updateManager.checkDownloadState()
    }

    function toCheckingPage() {
        isCheckVersion = true
        txtUpdateTitile.text = PenTr.current_version
        txtUpdateVersion.text = globalManager.osName + " " + globalManager.systemVersion
    }

    function toUpdatePage() {
        isCheckVersion = false
        btnUnDownload.text = PenTr.download_update
        txtUpdateTitile.text = PenTr.find_new_version
        txtUpdateVersion.text = updateManager.getNewVersion(
                    ) + " " + Math.round(updateManager.getUpdateSize(
                                             ) / 1024 / 1024 * 10) / 10.0 + "MB"
    }

    function mappingUpdateState() {
        switch (updateManager.updateState) {
        case TypeDefine.UpdateDownloading:
            btnDownloading.percent = updateManager.getDownloadPercent()
            btnDownloading.text = PenTr.downloading + btnDownloading.percent + "%"
            break
        case TypeDefine.UpdateDownloadFailed:
            alert.contentText = PenTr.net_error
            alert.open()
            break
        case TypeDefine.UpdateDownloaded:
            btnUnDownload.text = PenTr.install_and_reboot
            break
        case TypeDefine.UpdateMd5Checking:
            if (updateManager.getAlert() !== 1) {
                upgradeVersionPage.leftBarHidden = true
                upgradeVersionPage.slidePopEnabled = false
            }
            btnUnDownload.text = PenTr.md5_checking
            break
        case TypeDefine.UpdateMd5CheckFailed:
            if (updateManager.getAlert() !== 1) {
                upgradeVersionPage.leftBarHidden = false
                upgradeVersionPage.slidePopEnabled = true
            }
            btnUnDownload.text = PenTr.download_update
            updateManager.delInstallPackage()
            alertError.open()
            break
        case TypeDefine.UpdateMd5Checked:
            updateManager.startInstall()
            break
        case TypeDefine.UpdateInstalling:
            break
        case TypeDefine.UpdateInstallFailed:
            updateManager.setDownloadState(TypeDefine.Undownload)
            updateManager.delInstallPackage()
            alertError.open()
            break
        default:
            break
        }
    }

    Component.onCompleted: {
        var forceUpdate = updateManager.getAlert() === 1
        upgradeVersionPage.leftBarHidden = forceUpdate
        upgradeVersionPage.slidePopEnabled = !forceUpdate

        isCheckVersion = updateManager.updateState === TypeDefine.UnUpdateState
        if (isCheckVersion) {
            toCheckingPage()
        } else {
            toUpdatePage()
        }

        mappingUpdateState()
    }

    Connections {
        target: updateManager
        ignoreUnknownSignals: true

        onCheckFinished: {
            if (result) {
                updateManager.startDownload()
            } else {
                alert.contentText = PenTr.disk_can_not_enough
                alert.open()
            }
        }

        onRequestVersionFinished: {
            rectLoading.visible = false

            if (result) {
                if (updateManager.isLatestVersion) {
                    toast.open()
                } else {
                    toUpdatePage()
                }
            } else {
                alert.contentText = PenTr.net_error
                alert.open()
            }
        }

        onUpdateStateChanged: {
            mappingUpdateState()
        }

        onDownloadProgress: {
            btnDownloading.percent = percent
            btnDownloading.text = PenTr.downloading + percent + "%"
        }
    }

    AppText {
        id: txtUpdateTitile
        anchors.top: parent.top
        anchors.topMargin: 16
        anchors.left: parent.left
        anchors.leftMargin: 12
        font.weight: Font.DemiBold
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        horizontalAlignment: Text.AlignLeft
    }

    AppText {
        id: txtUpdateVersion
        anchors.top: parent.top
        anchors.topMargin: 44
        anchors.left: parent.left
        anchors.leftMargin: 12
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
    }

    AppButton {
        visible: isCheckVersion && !rectLoading.visible
        width: 112
        height: 48
        anchors.top: parent.top
        anchors.topMargin: 14
        anchors.right: parent.right
        anchors.rightMargin: 12
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        round: true
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_middle
        textColor: AppTheme.currentTheme.color_cyan_primary
        text: PenTr.manual_checking
        font.weight: Font.DemiBold

        onClicked: {
            if (!globalManager.netAvailable) {
                alert.contentText = PenTr.check_version_net_error
                alert.open()
                return
            }

            updateManager.requestUpgradeInfo()
            rectLoading.visible = true
        }
    }

    Rectangle {
        id: rectLoading
        visible: false
        width: 112
        height: 48
        radius: 24
        anchors.top: parent.top
        anchors.topMargin: 14
        anchors.right: parent.right
        anchors.rightMargin: 12
        color: AppTheme.currentTheme.color_elevation_bg_middle

        AppRotationImage {
            anchors.centerIn: parent
            source: AppTheme.currentTheme.icon_loading
            running: rectLoading.visible
        }
    }

    DownloadButton {
        id: btnUnDownload
        visible: !isCheckVersion && !btnDownloading.visible
        enabled: updateManager.updateState !== TypeDefine.UpdateMd5Checking
        anchors.top: parent.top
        anchors.topMargin: 80
        text: PenTr.install_and_reboot
        onClicked: {
            if (updateManager.updateState === TypeDefine.UpdateDownloaded) {
                if (globalManager.batPercent < 50) {
                    alert.contentText = PenTr.update_power_warning
                    alert.open()
                    return
                }

                alertTips.contentText = updateManager.getUpdatePreTips()
                alertTips.open()
            } else {
                downloadVersion()
            }
        }

        AppRotationImage {
            visible: updateManager.updateState === TypeDefine.UpdateMd5Checking
            source: AppTheme.currentTheme.icon_loading
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 94
        }
    }

    DownloadButton {
        id: btnDownloading
        visible: updateManager.updateState === TypeDefine.UpdateDownloading
        anchors.top: parent.top
        anchors.topMargin: 80
        text: PenTr.downloading
        isDownloading: true
    }

    AppText {
        id: txtContentTitle
        visible: !isCheckVersion
        anchors.top: parent.top
        anchors.topMargin: 160
        anchors.left: parent.left
        anchors.leftMargin: 12
        font.weight: Font.DemiBold
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        horizontalAlignment: Text.AlignLeft
        text: PenTr.update_content
    }

    AppText {
        id: txtContent
        visible: !isCheckVersion
        anchors.top: parent.top
        anchors.topMargin: 194
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.right: parent.right
        anchors.rightMargin: 12
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        horizontalAlignment: Text.AlignLeft
        wrapMode: Text.Wrap
        text: updateManager.getUpdates()
    }

    AlertPopup {
        id: alert
        btnText: PenTr.got_it
    }

    LongAlertPopup {
        id: alertTips
        btnText: PenTr.got_it
        interactive: false
        iconVisable: false

        onClosed: {
            updateManager.checkMd5()
        }
    }

    AppToast {
        id: toast
        contentText: PenTr.the_latest_version
        autoClose: true
    }

    AlertPopup {
        id: alertError
        contentText: PenTr.update_package_error
        btnText: PenTr.update_again

        onClicked: {
            updateManager.startDownload()
        }
    }
}
