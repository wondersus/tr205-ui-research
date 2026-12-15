import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../translator"

AppDrawer {
    id: control
    interactive: false

    signal canceled
    signal entered(string inputData)

    default property alias content: pData.data
    property alias flickable: appFlickable
    property alias scrollIndicator: verticalScrollIndicator

    property alias enterText: btnEnter.text
    property alias enterEnabled: btnEnter.enabled
    property alias placeholderText: txtInput.placeholderText
    property alias inputData: txtInput.text
    property alias maxLength: txtInput.maximumLength
    property bool isLoading: false

    AppFlickable {
        id: appFlickable
        anchors.top: rectTitle.bottom
        anchors.topMargin: 16
        width: parent.width
        height: parent.height - 36
        clip: true

        FocusScope {
            id: pData
            anchors.fill: parent
        }

        ScrollIndicator.vertical: ScrollIndicator {
            id: verticalScrollIndicator
            visible: false
        }
    }

    Rectangle {
        id: rectTitle
        width: AppTheme.currentTheme.var_title_bar_width
        height: AppTheme.currentTheme.var_title_bar_height
        color: AppTheme.currentTheme.color_base_bg_primary

        AppTextButton {
            id: btnCancel
            width: 80
            height: AppTheme.currentTheme.var_title_bar_height
            anchors.top: parent.top
            anchors.left: parent.left
            text: PenTr.cancel
            font.weight: Font.DemiBold
            enabled: !isLoading
            textColor: enabled ? AppTheme.currentTheme.color_gray_contrast_strongest_light : AppTheme.currentTheme.color_elevation_bg_high
            horizontalAlignment: Text.AlignLeft

            onClicked: {
                control.canceled()
                control.close()
            }
        }

        AppTextEdit {
            id: txtInput
            enabled: !isLoading
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: btnCancel.verticalCenter
            text: control.inputData
            maximumLength: control.maxLength
        }

        AppTextButton {
            id: btnEnter
            width: 80
            height: AppTheme.currentTheme.var_title_bar_height
            visible: !isLoading
            anchors.top: parent.top
            anchors.right: parent.right
            text: PenTr.next_step
            font.weight: Font.DemiBold
            textColor: enabled ? AppTheme.currentTheme.color_cyan_primary : AppTheme.currentTheme.color_elevation_bg_high
            horizontalAlignment: Text.AlignRight

            onClicked: control.entered(control.inputData)
        }

        AppRotationImage {
            id: imgLoading
            visible: isLoading
            anchors.right: parent.right
            anchors.rightMargin: 6
            anchors.verticalCenter: btnCancel.verticalCenter
            source: AppTheme.currentTheme.icon_loading
            sourceSize: Qt.size(20, 20)
        }
    }

    onOpened: {
        txtInput.forceActiveFocus()
    }

    onClosed: {
        txtInput.text = ""
    }
}
