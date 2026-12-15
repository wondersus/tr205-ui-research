import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: recordPage
    title: PenTr.create_new_record
    leftBarHidden: true
    slidePopEnabled: false

    property int recordTime: 0
    onRecordTimeChanged: {
        var milliseconds = Math.floor(recordTime % 1000 / 10)
        var seconds = Math.floor((recordTime / 1000) % 60)
        var minutes = Math.floor((recordTime / (1000 * 60)) % 60)

        minutes = (minutes < 10) ? ("0" + minutes) : minutes
        seconds = (seconds < 10) ? ("0" + seconds) : seconds
        milliseconds = (milliseconds < 10) ? ("0" + milliseconds) : milliseconds
        txtMinSec.text = minutes + ":" + seconds + ":"
        txtMs.text = milliseconds
    }

    function startRecord() {
        recordTime = 0
        recordManager.startRecord()
        timer.start()

        pingManager.pingClickEvent(PingDefine.PING_EVENT_RECORD_NEW)
    }

    function stopRecord() {
        recordManager.stopRecord()
        timer.stop()
    }

    Timer {
        id: timer
        interval: 100
        repeat: true

        onTriggered: {
            recordTime = recordTime + 100

            // 最多录制45分钟 45 * 60 * 1000
            if (recordTime > 2700000) {
                stopRecord()
                PenSettings.pageStack.pop()
            }
        }
    }

    Connections {
        target: recorderManager
        ignoreUnknownSignals: true

        onRecordSplChanged: {
            splComp.addSplData(spl)
        }
    }

    Component.onCompleted: {
        startRecord()
    }

    RecordSplComponent {
        id: splComp
        anchors.top: parent.top
    }

    RecordButtonEx {
        id: btnRecord
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter

        onClicked: {
            stopRecord()
            PenSettings.pageStack.pop()
        }
    }

    AppText {
        id: txtMinSec
        anchors.verticalCenter: btnRecord.verticalCenter
        anchors.right: btnRecord.left
        anchors.rightMargin: 50
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.family: "Gilroy"
        horizontalAlignment: Text.AlignRight
    }

    AppText {
        id: txtMs
        anchors.verticalCenter: btnRecord.verticalCenter
        anchors.right: btnRecord.left
        anchors.rightMargin: 30
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.family: "Gilroy"
        horizontalAlignment: Text.AlignRight
    }
}
