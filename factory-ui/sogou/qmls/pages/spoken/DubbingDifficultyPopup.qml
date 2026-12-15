import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.PingDefine 1.0

import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPopup {
    id: dubbingDifficultyPopup

    AppTextButton {
        id: btnCancel
        width: 80
        height: AppTheme.currentTheme.var_title_bar_height
        anchors.top: parent.top
        anchors.left: parent.left
        font.weight: Font.DemiBold
        text: PenTr.skip
        horizontalAlignment: Text.AlignLeft

        onClicked: {
            dubbingDifficultyPopup.close()
        }
    }

    AppText {
        id: txtTips
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 36
        width: 272
        text: PenTr.select_difficulty_tips
        wrapMode: Text.Wrap
        font.pixelSize: AppTheme.currentTheme.font_size_cn_16
        horizontalAlignment: Text.AlignHCenter
        color: AppTheme.currentTheme.color_gray_contrast_strong_dark
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 22
        spacing: 8

        Repeater {
            model: [PenTr.primary_rank, PenTr.middle_rank, PenTr.high_rank]
            AppButton {
                width: 93
                height: 48
                font.pixelSize: AppTheme.currentTheme.font_size_cn_20
                round: true
                backgroundColor: index === configManager.dubbingDifficulty ? AppTheme.currentTheme.color_cyan_primary : AppTheme.currentTheme.color_elevation_bg_middle
                textColor: index === configManager.dubbingDifficulty ? AppTheme.currentTheme.color_elevation_bg_low : AppTheme.currentTheme.color_gray_contrast_strongest_light
                text: modelData

                onClicked: {
                    configManager.dubbingDifficulty = index
                    dubbingDifficultyPopup.close()
                }
            }
        }
    }

    onClosed: {
        configManager.isDubbingNeedGuide = false
    }
}
