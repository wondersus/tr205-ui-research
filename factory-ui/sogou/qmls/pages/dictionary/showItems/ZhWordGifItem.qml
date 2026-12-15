import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"
import "../../../translator"

Item {
    id: zhWordGifItem
    width: 48
    height: 48

    property alias wordValue: wordText.text

    Image {
        cache: false
        width: 48
        height: 48
        anchors.centerIn: parent
        source: "qrc:/sogou/images/ic_rice_grid_red.png"

        Text {
            id: wordText
            anchors.centerIn: parent
            anchors.verticalCenterOffset: -1
            color: AppTheme.currentTheme.color_cyan_primary
            font.pixelSize: AppTheme.currentTheme.font_size_cn_32
            font.weight: Font.DemiBold
            font.family: "Source Han Serif SC"
        }
    }
}
