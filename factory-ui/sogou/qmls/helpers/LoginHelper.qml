import QtQuick 2.9

import "../AppUI"
import "../popups"
import "../components"
import "../translator"
import "../settings"

Item {
    id: loginHelper

    property string phoneNumber: ""

    KeyboardPopup {
        id: inputPhonePopup
        placeholderText: PenTr.input_phone_number
        maxLength: 11
        canBlankSpace: false
        canConvert: false
        canInputSymbol: false

        onEntered: {
            isLoading = true
            phoneNumber = inputData
            accountManager.sendSmsCode(phoneNumber)
        }
    }

    KeyboardPopup {
        id: inputCodePopup
        placeholderText: PenTr.input_sms_code
        maxLength: 5
        needAutoEnter: true
        enterEnabled: true
        canBlankSpace: false
        canConvert: false
        canInputSymbol: false

        onAutoEntered: {
            isLoading = true
            accountManager.confirmSmsCode(phoneNumber, inputData)
        }

        onEntered: {
            if (countDownTimer.running || enterText === "") {
                return
            }

            if (inputCodePopup.enterText == PenTr.re_send) {
                accountManager.sendSmsCode(phoneNumber)
            }
        }

        onClosed: {
            if (countDownTimer.running) {
                countDownTimer.stop()
            }

            toast.close()
            enterText = Qt.binding(function () {
                return countDownTimer.currentTime + "s"
            })
        }

        Component.onCompleted: {
            enterText = Qt.binding(function () {
                return countDownTimer.currentTime + "s"
            })
        }
    }

    AppToast {
        id: toast
        autoClose: true
        contentText: PenTr.send_sms_code + phoneNumber
    }

    AlertPopup {
        id: alert
        btnText: PenTr.got_it
    }

    LongAlertPopup {
        id: alertError
        interactive: false
        iconVisable: false
        btnText: PenTr.got_it

        onClicked: {
            PenSettings.pageStack.popMainPage()
        }
    }

    AppCountDownTimer {
        id: countDownTimer
        interval: 1000
        currentTime: 60

        onStoped: {
            alert.contentText = PenTr.sms_code_timeout
            inputCodePopup.enterText = PenTr.re_send
            alert.btnText = PenTr.get_again
            alert.open()
        }
    }

    Connections {
        target: globalManager
        ignoreUnknownSignals: true

        onOpenLoginMode: {
            inputPhonePopup.open()
        }

        onNetAvailableChanged: {
            if (!netAvailable || configManager.userName === "") {
                return
            }

            accountManager.userCheckin()
        }
    }

    Connections {
        target: accountManager
        ignoreUnknownSignals: true

        onSendSmsCodeDone: {
            inputPhonePopup.isLoading = false

            switch (status) {
            case 0:
                sendSmsCodeSuccess()
                break
            default:
                sendSmsCodeFail(status, statusText)
                break
            }
        }

        onConfirmSmsCodeDone: {
            countDownTimer.stop()
            inputCodePopup.isLoading = false

            switch (status) {
            case 0:
                confirmSmsCodeSuccess()
                return
            default:
                inputCodePopup.inputData = ""
                inputCodePopup.enterText = ""
                confirmSmsCodeFail(status, statusText)
                break
            }
        }

        onUserCheckinDone: {
            inputCodePopup.isLoading = false
            inputCodePopup.close()

            if (status != 0) {
                loginFail()
                return
            }

            configManager.userName = userName
            globalManager.loginSuccessed()
        }
    }

    Connections {
        target: apiManager
        ignoreUnknownSignals: true

        onLoginoutForced: {
            console.log("onLoginoutForced")
            accountManager.userCheckout()
            alertError.contentText = msgText
            alertError.btnText = PenTr.got_it
            alertError.open()
        }

        onSnNotActive: {
            console.log("onSnNotActive")
            alertError.contentText = msgText
            alertError.btnText = PenTr.got_it
            alertError.open()
        }

        onSnNotStorage: {
            console.log("onSnNotStorage")
            alertError.contentText = msgText
            alertError.btnText = PenTr.got_it
            alertError.open()
        }

        onSnForbidUse: {
            console.log("onSnForbidUse")
            alertError.contentText = msgText
            alertError.btnText = PenTr.got_it
            alertError.open()
        }

        onSnSsnIsEmpty: {
            console.log("onSnSsnIsEmpty")
            alertError.contentText = msgText
            alertError.btnText = PenTr.got_it
            alertError.open()
        }

        onSnSsnNotMatch: {
            console.log("onSnSsnNotMatch")
            alertError.contentText = msgText
            alertError.btnText = PenTr.got_it
            alertError.open()
        }
    }

    function sendSmsCodeSuccess() {
        if (inputPhonePopup.visible) {
            inputPhonePopup.close()
        }

        if (!inputCodePopup.visible) {
            inputCodePopup.open()
        }

        toast.open()
        countDownTimer.currentTime = 60
        inputCodePopup.enterText = Qt.binding(function () {
            return countDownTimer.currentTime + "s"
        })
        countDownTimer.start()
    }

    function sendSmsCodeFail(status, statusText) {
        alert.contentText = mappingErrorTips(status, statusText)
        alert.open()
    }

    function confirmSmsCodeSuccess() {
        inputCodePopup.isLoading = true
        accountManager.userCheckin()
    }

    function confirmSmsCodeFail(status, statusText) {
        alert.contentText = mappingErrorTips(status, statusText)
        alert.open()
    }

    function loginFail() {
        alert.contentText = PenTr.login_fail
        alert.open()
    }

    function mappingErrorTips(status, statusText) {
        var statusTips = ""
        switch (status) {
        case 28:
        case 8002:
            statusTips = PenTr.net_error
            break
        case 10001:
            statusTips = PenTr.system_busy
            break
        case 10002:
            statusTips = PenTr.phone_number_empty
            break
        case 10003:
            statusTips = PenTr.client_id_not_exist
            break
        case 20257:
        case 20202:
            statusTips = PenTr.sms_code_send_too_much
            break
        case 20203:
            statusTips = PenTr.phone_number_not_exist
            break
        case 20209:
            statusTips = PenTr.sms_code_error_too_much
            break
        case 20215:
        case 20204:
            statusTips = PenTr.operate_too_much
            break
        case 20213:
            statusTips = PenTr.send_sms_error
            break
        case 20216:
            statusTips = PenTr.input_sms_code_error
            alert.btnText = PenTr.input_again
            break
        case 20226:
            statusTips = PenTr.login_fail
            break
        case 20214:
            statusTips = PenTr.create_user_fail
            break
        case 30000:
            statusTips = PenTr.bind_dev_fail
            break
        default:
            statusTips = PenTr.net_error
            break
        }

        return statusTips
    }
}
