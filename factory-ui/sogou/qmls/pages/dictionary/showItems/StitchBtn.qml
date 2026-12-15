import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

import com.sogou.PingDefine 1.0

Item {
    id: stitchBtn
    height: showEnable ? 122 + 20 : 78 + 20
    width: parent.width
    clip: true

    property bool showEnable: true

    signal clicked

    AppButton {
        id: btnStitchSearch
        height: 40
        width: 296
        radius: 20
        anchors.top: parent.top
        anchors.topMargin: 20
        anchors.horizontalCenter: parent.horizontalCenter
        text: PenTr.stitch_search
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_low
        textColor: AppTheme.currentTheme.color_cyan_primary
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold

        onClicked: {
            stitchBtn.clicked()
            pingManager.pingClickEvent(
                        PingDefine.PING_EVENT_DICTIONARY_STITCH_SEARCH)
        }

        visible: showEnable
    }

    AppButton {
        id: btnErrorWord
        height: 40
        width: 296
        radius: 20
        anchors.top: showEnable ? btnStitchSearch.bottom : parent.top
        anchors.topMargin: showEnable ? 4 : 20
        anchors.horizontalCenter: parent.horizontalCenter
        text: PenTr.error_words_btn_tips
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_low
        textColor: AppTheme.currentTheme.color_gray_contrast_stronger_glow
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold

        onClicked: {
            if (contentValue === "") {
                return
            }

            pingManager.addErrorWordData(contentValue)
            toast.open()
        }
    }

    Text {
        anchors.top: btnErrorWord.bottom
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_14
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        text: PenTr.from_sogou_search
    }

    AppToast {
        id: toast
        autoClose: true
        contentText: PenTr.error_words_feedback
    }

    Component.onDestruction: {
        toast.close()
    }
}
