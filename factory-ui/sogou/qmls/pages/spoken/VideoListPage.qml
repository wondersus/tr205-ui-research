import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.8
import com.sogou.TypeDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppPage {
    id: videoListPage
    title: PenTr.daily_interesting_dubbing

    property bool isVideoListPage: true

    // 获取月份的英文
    function getMonthEn(dateTimeString) {
        var date = Date.fromLocaleString(Qt.locale(), dateTimeString,
                                         "yyyyMMdd")
        var en_mon_arr = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Spt", "Oct", "Nov", "Dec"]
        return en_mon_arr[date.getMonth()]
    }

    // 获取日期
    function getDay(dateTimeString) {
        var date = Date.fromLocaleString(Qt.locale(), dateTimeString,
                                         "yyyyMMdd")
        return date.getDate()
    }

    Connections {
        target: spokenManager
        ignoreUnknownSignals: true

        onGetQuestionRequested: {
            imageLoading.visible = false
            if (!result) {
                itemError.visible = true
            }
        }

        onPlaybackPathChanged: {
            if (result) {
                videoPlayerPopup.playbackPath = playbackPath
                videoPlayerPopup.downloadState = TypeDefine.Downloaded
            } else {
                videoPlayerPopup.downloadState = TypeDefine.DownloadFailed
            }
        }
    }

    ImagePathView {
        id: pathView
        anchors.top: parent.top
        anchors.topMargin: 6
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        width: parent.width
        model: spokenManager

        onPlayVideo: {
            videoPlayerPopup.playbackPath = playbackPath
            videoPlayerPopup.open()
        }

        AppRotationImage {
            id: imageLoading
            anchors.centerIn: parent
            source: AppTheme.currentTheme.icon_loading
            sourceSize: Qt.size(24, 24)
            running: imageLoading.visible
        }

        Item {
            id: itemError
            visible: false
            anchors.fill: parent

            AppText {
                anchors.centerIn: parent
                color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                font.pixelSize: AppTheme.currentTheme.font_size_cn_18
                font.weight: Font.DemiBold
                text: PenTr.loading_fail_reload
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    imageLoading.visible = true
                    itemError.visible = false
                    spokenManager.getQuestion()
                }
            }
        }
    }

    VideoPlayerPopup {
        id: videoPlayerPopup

        onStartReading: {
            sentenceManager.initData(pathView.currentIndex)
            PenSettings.pageStack.pushPage(PenSettings.page_sentence_list)
        }
    }

    Component.onCompleted: {
        spokenManager.getQuestion()
    }
}
