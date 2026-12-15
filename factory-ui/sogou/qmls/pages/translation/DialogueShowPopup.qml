import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../translator"

Popup {
    id: control
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    focus: true
    modal: true
    margins: 0
    padding: 0
    topPadding: 0
    visible: false

    property alias text: txtTrans.text

    background: Rectangle {
        anchors.fill: parent
        color: AppTheme.currentTheme.color_base_bg_primary
    }

    onOpened: {
        flickable.contentY = 0
    }

    Flickable {
        id: flickable
        anchors.fill: parent
        contentHeight: txtTrans.textHeight + 16
        clip: true
        rotation: configManager.isLeftHand ? 180 : 0

        AppMouseArea {
            width: parent.width
            height: txtTrans.textHeight < AppTheme.currentTheme.var_screen_height ? AppTheme.currentTheme.var_screen_height : txtTrans.textHeight
            onDoubleClicked: control.close()
        }

        AppText {
            id: txtTrans
            anchors.top: parent.top
            anchors.topMargin: 16
            anchors.left: parent.left
            anchors.leftMargin: 12
            anchors.right: parent.right
            anchors.rightMargin: 12
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 14
            wrapMode: TextEdit.Wrap
            font.pixelSize: AppTheme.currentTheme.font_size_cn_28
            font.family: "Gilroy"
            font.weight: Font.DemiBold
            textFormat: Text.RichText
            horizontalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        }
    }
}
