import QtQuick 2.9

import "../AppUI"
import "../translator"

AppPage {
    id: webViewPage

    property string text: ""

    Loader {
        id: loader
        anchors.fill: parent
        asynchronous: true
        sourceComponent: null
    }

    Item {
        id: itemLoading
        anchors.fill: parent
        visible: loader.status !== Loader.Ready

        AppText {
            id: txtTips
            anchors.centerIn: parent
            font.pixelSize: AppTheme.currentTheme.font_size_cn_20
            verticalAlignment: Text.AlignLeft
            color: AppTheme.currentTheme.color_gray_contrast_stronger_glow
            text: PenTr.loading
        }
    }
    Component.onCompleted: {
        timer.start()
    }

    Timer {
        id: timer
        interval: 10
        repeat: false

        onTriggered: {
            loader.sourceComponent = commonComp
        }
    }

    Component {
        id: commonComp

        Flickable {
            anchors.fill: parent
            contentHeight: textHtml.paintedHeight
            clip: true

            Text {
                id: textHtml
                leftPadding: 12
                rightPadding: 12
                visible: webViewPage.text.length > 0
                anchors.fill: parent
                font.pixelSize: AppTheme.currentTheme.font_size_cn_14
                wrapMode: Text.Wrap
                textFormat: Text.RichText
                color: AppTheme.currentTheme.color_gray_contrast_strongest_light
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignTop
                text: webViewPage.text
            }
        }
    }
}
