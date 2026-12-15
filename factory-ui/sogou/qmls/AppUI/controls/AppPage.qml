import QtQuick 2.9
import QtQuick.Controls 2.2

import "../styles"
import "../settings"

Page {
    id: page
    width: AppTheme.currentTheme.var_screen_width
    height: AppTheme.currentTheme.var_screen_height
    StackView.visible: true

    default property alias content: pData.data
    property alias backgroundColor: bg.color
    property alias titleFont: txtTitle.font

    property alias navBarVisible: navBarItem.visible
    property bool leftBarHidden: false
    property bool titleHidden: false

    property bool backNavEnabled: true // 返回上一级按钮是否可用
    property bool slidePopEnabled: true // 右滑关闭是否可用
    property bool textScanEnabled: true // 进行扫描是否可用

    signal slidePopped
    signal popped

    background: Rectangle {
        id: bg
        anchors.fill: parent
        color: AppTheme.currentTheme.color_base_bg_primary
    }

    FocusScope {
        id: pData
        anchors.fill: parent
        anchors.topMargin: navBarVisible ? AppTheme.currentTheme.var_title_bar_height : 0
    }

    Item {
        id: navBarItem
        width: AppTheme.currentTheme.var_title_bar_width
        height: AppTheme.currentTheme.var_title_bar_height

        Item {
            id: btnBack
            visible: !leftBarHidden
            width: Math.max(Math.min(rectTitle.width, 200), 80)
            height: AppTheme.currentTheme.var_title_bar_height

            AppIcon {
                anchors.left: parent.left
                anchors.leftMargin: 6
                anchors.verticalCenter: parent.verticalCenter
                source: AppTheme.currentTheme.icon_arrow_back
                opacity: mouseArea.containsMouse ? 0.4 : 1
            }

            MouseArea {
                id: mouseArea
                hoverEnabled: true
                enabled: backNavEnabled
                anchors.fill: parent
                onClicked: {
                    popped()
                    pageStack.pop()
                }
            }
        }

        Item {
            id: rectTitle
            visible: !titleHidden
            width: txtTitle.textWidth + 8
            height: AppTheme.currentTheme.var_title_bar_height
            anchors.left: parent.left
            anchors.leftMargin: leftBarHidden ? 8 : 28

            AppText {
                id: txtTitle
                anchors.verticalCenter: parent.verticalCenter
                width: AppTheme.currentTheme.var_title_bar_text_width
                maximumLineCount: 1
                elide: Text.ElideRight
                text: title
                font.pixelSize: AppTheme.currentTheme.font_size_cn_14
                color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
                horizontalAlignment: Text.AlignLeft
            }
        }
    }
}
