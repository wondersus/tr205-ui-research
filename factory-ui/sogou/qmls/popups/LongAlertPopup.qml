import QtQuick 2.9
import QtQuick.Controls 2.2

import "../AppUI"
import "../components"
import "../translator"

AppPopup {
    id: control

    property alias btnText: btnAlert.text
    property alias btnColor: btnAlert.textColor
    property alias btnEnabled: btnAlert.enabled

    property alias contentText: txtContent.text

    signal clicked

    ButtonSecondary {
        id: btnAlert
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        width: 160
        textColor: AppTheme.currentTheme.color_gray_contrast_strongest_light

        onClicked: {
            control.close()
            control.clicked()
        }
    }

    Flickable {
        width: parent.width
        anchors.top: parent.top
        anchors.topMargin: AppTheme.currentTheme.var_title_bar_height
        anchors.bottom: btnAlert.top
        anchors.bottomMargin: 4
        contentHeight: txtContent.textHeight
        clip: true

        AppText {
            id: txtContent
            anchors.centerIn: parent
            width: 272
            wrapMode: Text.Wrap
            elide: Text.ElideRight
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
            font.weight: Font.DemiBold
        }
    }
}
