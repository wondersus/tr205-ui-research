import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.9

import "../../AppUI"
import "../../components"
import "../../settings"

Item {
    id: control
    width: AppTheme.currentTheme.var_screen_height
    height: index === listView.count - 1
            && (txtSource.height + itemTrans.height + 36)
            < 320 ? 320 : (txtSource.height + itemTrans.height + 36)

    signal startPlay
    signal startShow

    Rectangle {
        id: rectTips
        anchors.left: parent.left
        anchors.leftMargin: 6
        anchors.top: parent.top
        anchors.topMargin: 26
        width: 4
        height: 4
        radius: 2
        color: modelData.isLeft ? AppTheme.currentTheme.color_red_primary : AppTheme.currentTheme.color_cyan_primary
    }

    AppText {
        id: txtSource
        anchors.top: parent.top
        anchors.topMargin: 16
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.right: parent.right
        anchors.rightMargin: 12
        topPadding: 0
        wrapMode: TextEdit.Wrap
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        color: modelData.isLeft ? AppTheme.currentTheme.color_up_source_text : AppTheme.currentTheme.color_down_source_text
        textFormat: Text.RichText
        horizontalAlignment: Text.AlignLeft
        text: modelData.sourceText
        font.family: "Gilroy"
        lineHeight: 0.9
    }

    Item {
        id: itemTrans
        width: parent.width
        height: txtTrans.paintedHeight + (voiceIcon.visible ? 24 : 0)
        anchors.top: txtSource.bottom
        anchors.topMargin: 4

        AppText {
            id: txtTrans
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.rightMargin: 12
            topPadding: 0
            wrapMode: TextEdit.Wrap
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            color: modelData.isLeft ? AppTheme.currentTheme.color_up_trans_text : AppTheme.currentTheme.color_down_trans_text
            textFormat: Text.PlainText
            horizontalAlignment: Text.AlignLeft
            text: modelData.transText
            font.family: "Gilroy"
            font.weight: Font.DemiBold
            lineHeight: 0.9
        }

        VoiceIcon {
            id: voiceIcon
            visible: modelData.hasTtsFile
            anchors.top: txtTrans.bottom
            anchors.topMargin: 8
            anchors.left: parent.left
            anchors.leftMargin: 12
            running: listView.playIndex === index
                     && player.playbackState === Audio.PlayingState
        }

        AppMouseArea {
            id: mouseArea
            anchors.fill: parent
            onDoubleClicked: startShow()
            onClicked: startPlay()
        }
    }

    AppRotationImage {
        visible: modelData.sourceText === ""
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.verticalCenter: rectTips.verticalCenter
        source: AppTheme.currentTheme.icon_loading
        sourceSize: Qt.size(20, 20)
    }
}
