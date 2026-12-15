import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../translator"

AppVDrawer {
    id: control

    property alias btnText: btnConfirm.text
    property alias btnColor: btnConfirm.textColor
    property alias btnBgColor: btnConfirm.backgroundColor
    property alias btnEnabled: btnConfirm.enabled

    property alias contentText: txtContent.text

    signal canceled
    signal clicked

    Item {
        width: parent.width
        height: AppTheme.currentTheme.var_title_bar_height

        AppImageBase {
            id: imgClose
            anchors.top: parent.top
            anchors.topMargin: 8
            anchors.horizontalCenter: parent.horizontalCenter
            visible: control.visible && control.y >= 0
            source: AppTheme.currentTheme.icon_arrow_slide_down
        }

        AppTextButton {
            id: btnCancel
            width: 80
            height: parent.height
            anchors.top: parent.top
            anchors.left: parent.left
            font.weight: Font.DemiBold
            text: PenTr.cancel
            horizontalAlignment: Text.AlignLeft

            onClicked: {
                control.close()
                control.canceled()
            }
        }
    }

    AppButton {
        id: btnConfirm
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        width: 146
        height: 48
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        round: true
        backgroundColor: AppTheme.currentTheme.color_elevation_bg_middle
        textColor: AppTheme.currentTheme.color_gray_contrast_strongest_light

        onClicked: {
            control.close()
            control.clicked()
        }
    }

    Item {
        width: parent.width
        anchors.top: parent.top
        anchors.topMargin: AppTheme.currentTheme.var_title_bar_height
        anchors.bottom: btnConfirm.top

        AppText {
            id: txtContent
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 24
            width: 146
            wrapMode: Text.Wrap
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
            font.weight: Font.DemiBold
        }
    }
}
