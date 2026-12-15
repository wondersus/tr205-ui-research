import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppFlickablePage {
    id: exportWordHelpPage
    title: PenTr.export_new_words_notebook_help
    flickable.contentHeight: txtTitle.textHeight + txtContent.textHeight + 52

    AppText {
        id: txtTitle
        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.right: parent.right
        anchors.rightMargin: 12
        wrapMode: Text.Wrap
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
        text: PenTr.export_new_words_notebook_help_title
    }

    AppText {
        id: txtContent
        anchors.top: txtTitle.bottom
        anchors.topMargin: 24
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.right: parent.right
        anchors.rightMargin: 12
        wrapMode: Text.Wrap
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignLeft
        color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
        text: PenTr.export_new_words_notebook_help_content
    }
}
