import QtQuick 2.9
import QtQuick.Controls 2.2
import QtMultimedia 5.8
import com.sogou.PingDefine 1.0
import com.sogou.TypeDefine 1.0

import "../../AppUI"
import "../../components"
import "../../popups"
import "../../settings"
import "../../translator"

AppDrawer {
    id: control
    interactive: false

    signal startReading
    property int downloadState: TypeDefine.Undownload
    property string playbackPath: ""
    property bool isClosed: true

    onOpened: {
        isClosed = false

        if (playbackPath === "" || !globalManager.fileExists(playbackPath)) {
            downloadState = TypeDefine.Downloading
            spokenManager.downloadVideo(pathView.currentIndex)
        } else {
            downloadState = TypeDefine.Downloaded
            video.source = globalManager.toUrl(playbackPath)
            txtError.visible = false
            video.play()
            pingManager.pingClickEvent(PingDefine.PING_EVENT_DUBBING_PLAY_VIDEO)
        }
    }

    onClosed: {
        video.stop()
        rectControl.visible = false
        txtError.visible = false
        isClosed = true
    }

    onDownloadStateChanged: {
        switch (downloadState) {
        case TypeDefine.DownloadFailed:
            txtError.visible = true
            spokenManager.downloadVideo(pathView.currentIndex)
            break
        case TypeDefine.Downloaded:
            video.source = globalManager.toUrl(playbackPath)
            txtError.visible = false
            video.play()
            pingManager.pingClickEvent(PingDefine.PING_EVENT_DUBBING_PLAY_VIDEO)
            break
        }
    }

    Video {
        id: video
        anchors.fill: parent
        notifyInterval: 500
        fillMode: VideoOutput.Stretch

        onStopped: {
            rectControl.visible = true
            pingManager.pingClickEvent(
                        PingDefine.PING_EVENT_DUBBING_VIDEO_FINISH)
        }

        onPlaying: {
            rectControl.visible = false
        }

        onErrorChanged: {
            if (error !== MediaPlayer.NoError) {
                txtError.visible = true
            }
        }

        AppProgressBar {
            anchors.bottom: parent.bottom
            width: parent.width
            value: video.position / video.duration
        }

        AppRotationImage {
            id: imageLoading
            visible: (video.position === 0
                      && video.playbackState === MediaPlayer.PlayingState
                      && video.error === MediaPlayer.NoError)
                     || downloadState === TypeDefine.Downloading
            anchors.centerIn: parent
            source: AppTheme.currentTheme.icon_loading
            sourceSize: Qt.size(24, 24)
            running: imageLoading.visible
        }

        AppText {
            id: txtError
            visible: false
            anchors.centerIn: parent
            color: AppTheme.currentTheme.color_gray_contrast_strong_dark
            font.pixelSize: AppTheme.currentTheme.font_size_cn_18
            font.weight: Font.DemiBold
            text: PenTr.video_play_error
        }

        AppMouseArea {
            anchors.fill: parent
            onDoubleClicked: {
                video.stop()
            }
        }
    }

    Rectangle {
        id: rectControl
        visible: false
        anchors.fill: parent
        color: "#CC0B0B14"

        ButtonSecondary {
            width: 160
            anchors.top: parent.top
            anchors.topMargin: 33
            backgroundColor: AppTheme.currentTheme.color_elevation_bg_high
            text: PenTr.replay

            onClicked: {
                video.play()
                pingManager.pingClickEvent(
                            PingDefine.PING_EVENT_DUBBING_PLAY_VIDEO)
            }
        }

        ButtonPrimary {
            width: 160
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 33
            text: PenTr.start_reading

            onClicked: {
                if (!isClosed) {
                    isClosed = true
                    video.stop()
                    control.close()
                    startReading()
                }
            }
        }
    }

    Item {
        anchors.left: parent.left
        anchors.top: parent.top
        width: 30
        height: 30

        AppImageBase {
            anchors {
                left: parent.left
                leftMargin: 6
                top: parent.top
                topMargin: 6
            }
            source: AppTheme.currentTheme.icon_close_btn
            opacity: mouseArea.pressed ? 0.4 : 1.0
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            onClicked: {
                video.stop()
                control.close()
            }
        }
    }
}
