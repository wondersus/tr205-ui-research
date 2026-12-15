import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: feedbackPage
    title: PenTr.feedback

    property bool isRecorded: false

    function startRecord() {
        console.log("startRecord")
        txtTips.text = Qt.binding(function () {
            return countDownTimer.currentTime + PenTr.record_finish_tips
        })

        devManager.setScrBrightTimeTimerEnabled(false)
        feedbackManager.startRecord()

        isRecorded = false
        countDownTimer.currentTime = 60
        countDownTimer.start()
    }

    function stopRecord() {
        console.log("stopRecord")
        feedbackManager.stopRecord()
        devManager.setScrBrightTimeTimerEnabled(true)
        countDownTimer.stop()
    }

    function submitFeedback(phone) {
        if (!globalManager.netAvailable) {
            connectNetconfirm.open()
            return
        }

        if (feedbackManager.getDuration() < 1.0) {
            initView()
            toast.isLoading = false
            toast.contentText = PenTr.record_too_short
            toast.running = true
            toast.open()
            return
        }

        feedbackManager.submitFeedback(phone)
        toast.isLoading = true
        toast.contentText = PenTr.submiting
        toast.open()
    }

    function clearData() {
        feedbackManager.stopRecord()
        feedbackManager.clearSaveFiles()
        devManager.setScrBrightTimeTimerEnabled(true)
        countDownTimer.stop()
        toast.close()
    }

    function initView() {
        isRecorded = false
        txtTips.text = PenTr.feedback_tips
        btnReRecord.visible = false
    }

    onSlidePopped: clearData()
    onPopped: clearData()
    Component.onDestruction: clearData()

    Connections {
        target: feedbackManager
        ignoreUnknownSignals: true

        onRecordFinished: {
            if (feedbackManager.getDuration() < 1.0) {
                initView()
                toast.isLoading = false
                toast.contentText = PenTr.record_too_short
                toast.running = true
                toast.open()
            } else {
                isRecorded = true
                btnReRecord.visible = true
                txtTips.text = feedbackManager.getDuration() + PenTr.second
            }
        }

        onFeedbackSubmited: {
            toast.isLoading = false
            toast.running = true
            if (result) {
                toast.contentText = PenTr.feedback_submit_success
                PenSettings.pageStack.pop()
            } else {
                toast.contentText = PenTr.feedback_submit_fail
            }
        }
    }

    AppCountDownTimer {
        id: countDownTimer
        interval: 1000
        currentTime: 60

        onStoped: {
            stopRecord()
        }
    }

    AppText {
        id: txtTips
        anchors.top: parent.top
        anchors.topMargin: 7
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: PenTr.feedback_tips
    }

    AppButton {
        id: btnRecord
        visible: !btnReRecord.visible
        anchors.top: parent.top
        anchors.topMargin: 34
        anchors.horizontalCenter: parent.horizontalCenter
        width: 296
        height: 48
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        round: true
        backgroundColor: isRecorded ? AppTheme.currentTheme.color_elevation_bg_middle : AppTheme.currentTheme.color_cyan_primary
        textColor: isRecorded ? AppTheme.currentTheme.color_gray_contrast_stronger_glow : AppTheme.currentTheme.color_base_bg_primary
        opacity: 1.0
        text: pressed ? PenTr.release_finish : PenTr.press_record

        property bool isPressAndHold: false
        onPressAndHold: {
            if (!globalManager.netAvailable) {
                connectNetconfirm.open()
                return
            }

            if (isPressAndHold) {
                return
            }

            isPressAndHold = true
            startRecord()
        }

        onReleased: {
            if (isPressAndHold) {
                isPressAndHold = false
                stopRecord()
            }
        }

        onCanceled: {
            if (isPressAndHold) {
                isPressAndHold = false
                stopRecord()
            }
        }
    }

    AppButton {
        id: btnReRecord
        visible: false
        anchors.top: parent.top
        anchors.topMargin: 34
        anchors.horizontalCenter: parent.horizontalCenter
        width: 296
        height: 48
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        round: true
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_middle
        textColor: AppTheme.currentTheme.color_gray_contrast_stronger_glow
        opacity: 1.0
        text: PenTr.re_record

        onClicked: initView()
    }

    AppButton {
        enabled: isRecorded
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        width: 296
        height: 48
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        round: true
        backgroundColor: isRecorded ? AppTheme.currentTheme.color_cyan_primary : AppTheme.currentTheme.color_elevation_bg_middle
        textColor: isRecorded ? AppTheme.currentTheme.color_base_bg_primary : AppTheme.currentTheme.color_gray_contrast_stronger_glow
        opacity: 1.0
        text: PenTr.submit_feedback

        onClicked: {
            if (configManager.userName !== "") {
                submitFeedback(configManager.userName)
            } else {
                inputPhonePopup.open()
            }
        }
    }

    KeyboardPopup {
        id: inputPhonePopup
        placeholderText: PenTr.input_phone_number
        maxLength: 11
        canBlankSpace: false
        canConvert: false
        canInputSymbol: false
        enterText: PenTr.submit

        onEntered: {
            submitFeedback(inputPhonePopup.inputData)
            inputPhonePopup.close()
        }
    }

    AppToast {
        id: toast
    }

    ConfirmPopup {
        id: connectNetconfirm
        btnText: PenTr.connect_wlan
        contentText: PenTr.feedback_net_error
        btnColor: AppTheme.currentTheme.color_cyan_primary
        btnBgColor: AppTheme.currentTheme.color_cyan_secondary

        onClicked: {
            PenSettings.pageStack.pushSettingsPage(
                        PenSettings.page_wifi_settings)
        }
    }
}
