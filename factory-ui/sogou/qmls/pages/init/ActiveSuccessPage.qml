import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: activeSuccessPage
    leftBarHidden: true
    title: PenTr.active
    slidePopEnabled: false
    textScanEnabled: false

    AppText {
        anchors.top: parent.top
        anchors.topMargin: 28
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: AppTheme.currentTheme.font_size_cn_20
        text: PenTr.active_success
        font.weight: Font.DemiBold
    }

    ButtonPrimary {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 22
        text: PenTr.start_experience

        onClicked: {
            PenSettings.pageStack.popMainPage()
        }
    }
}
