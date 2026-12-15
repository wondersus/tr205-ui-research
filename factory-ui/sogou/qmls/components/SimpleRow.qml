import QtQuick 2.0
import "../AppUI"

AppSimpleRow {
    property alias title: textTitle.text
    property alias statusText: textStatus.text
    property alias statusVisable: textStatus.visible
    property alias iconSource: icon.source
    property alias iconSourceSize: icon.sourceSize
    property alias iconVisable: icon.visible
    property alias maxWidth: textTitle.width

    AppIcon {
        id: icon
        visible: false
        anchors.left: parent.left
        anchors.leftMargin: 10
        anchors.verticalCenter: parent.verticalCenter
    }

    AppText {
        id: textTitle
        anchors.left: parent.left
        anchors.leftMargin: icon.visible ? 54 : 10
        anchors.verticalCenter: parent.verticalCenter
        width: 166
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        font.weight: Font.DemiBold
        font.family: "Gilroy"
        elide: Text.ElideRight
        maximumLineCount: 1
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
    }

    AppText {
        id: textStatus
        visible: false
        anchors.right: parent.right
        anchors.rightMargin: 26
        anchors.verticalCenter: parent.verticalCenter
        width: 60
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignRight
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
    }

    AppIcon {
        anchors.right: parent.right
        anchors.rightMargin: 2
        anchors.verticalCenter: parent.verticalCenter
        source: AppTheme.currentTheme.icon_arrow_right
    }
}
