import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: attributeSwitchPage
    title: PenTr.settings

    property int type: -1
    onTypeChanged: {
        switch (type) {
        case PenSettings.switch_auto_voice:
            attributeSwitchPage.title = PenTr.auto_voice
            btnSwitch.text = PenTr.auto_voice
            btnSwitch.checked = configManager.isAutoVoice
            txtTips.text = Qt.binding(function () {
                return configManager.isAutoVoice ? PenTr.auto_voice_close_tips : PenTr.auto_voice_open_tips
            })
            break
        case PenSettings.switch_fold_line_scan:
            attributeSwitchPage.title = PenTr.fold_line_scan
            btnSwitch.text = PenTr.fold_line_continue_scan
            btnSwitch.checked = configManager.isFoldLineScan
            txtTips.text = PenTr.fold_line_scan_tips
            break
        default:
            break
        }
    }

    AppSwitchDelegate {
        id: btnSwitch
        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter

        onClicked: {
            switch (type) {
            case PenSettings.switch_auto_voice:
                configManager.isAutoVoice = !configManager.isAutoVoice
                break
            case PenSettings.switch_fold_line_scan:
                configManager.isFoldLineScan = !configManager.isFoldLineScan
                break
            default:
                break
            }
        }
    }

    AppText {
        id: txtTips
        anchors.top: parent.top
        anchors.topMargin: 72
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.right: parent.right
        anchors.rightMargin: 12
        wrapMode: Text.Wrap
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        lineHeight: 0.8
    }

    Component.onDestruction: {
        switch (type) {
        case PenSettings.switch_auto_voice:
            if (configManager.isAutoVoice) {
                pingManager.pingClickEvent(
                            PingDefine.PING_EVENT_SETTINGS_AUTO_VOICE)
            }

            break
        case PenSettings.switch_fold_line_scan:
            if (configManager.isFoldLineScan) {
                pingManager.pingClickEvent(
                            PingDefine.PING_EVENT_SETTINGS_FOLD_LINE_SCAN)
            }
            break
        default:
            break
        }
    }
}
