import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

Item {
    id: zhWordDetailsItem
    width: parent.width
    height: bushouTitle.height + bishunTitle.anchors.topMargin +
            jiegouTitle.height + jiegouTitle.anchors.topMargin +
            bishunValue.height +  + bushouTitle.anchors.topMargin

    property string bihuaText: ""
    property string bishunText: ""
    property string bushouText: ""
    property string jiegouText: ""

    Text {
        id: bushouTitle
        anchors.top: parent.top
        anchors.topMargin: 10
        anchors.left: parent.left
        anchors.leftMargin: 12
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        text: qsTr("部首:")
    }

    Text {
        id: bushouValue
        anchors.left: bushouTitle.right
        anchors.leftMargin: 5
        anchors.verticalCenter: bushouTitle.verticalCenter
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold
        text: bushouText
        font.family: "Source Han Serif SC"
    }


    Text {
        id: bihuaTitle
        anchors.top: parent.top
        anchors.topMargin: 10
        anchors.left: parent.left
        anchors.leftMargin: 168
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        text: qsTr("笔画:")
    }
    Text {
        id: bihuaValue
        anchors.left: bihuaTitle.right
        anchors.leftMargin: 5
        anchors.verticalCenter: bihuaTitle.verticalCenter
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold
        text: bihuaText + qsTr("笔")
        font.family: "Source Han Serif SC"
    }


    Text {
        id: jiegouTitle
        anchors.top: bushouTitle.bottom
        anchors.topMargin: 6
        anchors.left: parent.left
        anchors.leftMargin: 12
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        text: qsTr("结构:")
    }

    Text {
        id: jiegouValue
        anchors.left: jiegouTitle.right
        anchors.leftMargin: 5
        anchors.verticalCenter: jiegouTitle.verticalCenter
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold
        text: jiegouText
        font.family: "Source Han Serif SC"
    }

    Text {
        id: bishunTitle
        anchors.top: jiegouTitle.bottom
        anchors.topMargin: 6
        anchors.left: parent.left
        anchors.leftMargin: 12
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        text: qsTr("笔顺:")
    }

    Text {
        id: bishunValue
        anchors.left: bishunTitle.right
        anchors.leftMargin: 5
        anchors.right: parent.right
        anchors.rightMargin: 12
        wrapMode: Text.Wrap
        anchors.top: bishunTitle.top
        color: AppTheme.currentTheme.color_gray_contrast_strongest_light
        font.pixelSize: AppTheme.currentTheme.font_size_cn_18
        font.weight: Font.DemiBold
        text: bishunText
        font.family: "Source Han Serif SC"
    }
}
