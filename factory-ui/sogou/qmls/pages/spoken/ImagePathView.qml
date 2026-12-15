import QtQuick 2.9
import QtQuick.Controls 2.2
import QtGraphicalEffects 1.0

import "../../AppUI"
import "../../settings"

Rectangle {
    id: coverflow
    color: AppTheme.currentTheme.color_base_bg_primary

    property alias model: pathView.model
    property alias itemCount: pathView.pathItemCount
    property alias currentIndex: pathView.currentIndex

    signal playVideo(string videoUrl, string playbackPath)

    PathView {
        id: pathView
        anchors.fill: parent
        path: coverFlowPath
        pathItemCount: 3
        preferredHighlightBegin: 0.5
        preferredHighlightEnd: 0.5

        delegate: Item {
            id: delegateItem
            width: 228
            height: 128
            z: PathView.iconZ
            scale: PathView.iconScale
            opacity: pathView.currentIndex === index ? 1 : 0.6

            AppImageBase {
                id: _image
                visible: _image.status === Image.Ready
                source: modelData.coverUrl
                width: delegateItem.width
                height: delegateItem.height
                asynchronous: true
                cache: true
            }

            AppImageBase {
                id: default_image
                visible: _image.status !== Image.Ready
                source: AppTheme.currentTheme.icon_video_default_image
                smooth: true
            }

            AppImageBase {
                id: _mask
                source: AppTheme.currentTheme.icon_video_mask
                smooth: true
            }

            AppText {
                anchors {
                    right: _image.right
                    rightMargin: 8
                    bottom: _image.bottom
                    bottomMargin: 22
                }
                font {
                    pixelSize: AppTheme.currentTheme.font_size_cn_22
                    weight: Font.DemiBold
                    family: "Gilroy"
                }
                text: getDay(modelData.date)
                style: Text.Outline
                styleColor: "#1F000000"
            }

            AppText {
                anchors {
                    right: _image.right
                    rightMargin: 8
                    bottom: _image.bottom
                    bottomMargin: 8
                }
                font {
                    pixelSize: AppTheme.currentTheme.font_size_cn_14
                    weight: Font.DemiBold
                    family: "Gilroy"
                }
                text: getMonthEn(modelData.date)
                style: Text.Outline
                styleColor: "#1F000000"
            }

            Rectangle {
                visible: pathView.currentIndex === index
                anchors.centerIn: parent
                width: 56
                height: 56
                radius: 28
                color: "#990B0B14"

                AppImageBase {
                    visible: !progress.visible
                    anchors.centerIn: parent
                    source: AppTheme.currentTheme.icon_play_video_btn
                }

                MouseArea {
                    anchors.fill: parent
                    anchors.margins: -5
                    enabled: parent.visible

                    onClicked: {
                        playVideo(modelData.videoUrl, modelData.playbackPath)
                    }
                }
            }

            transform: Rotation {
                origin.x: _image.width / 2.0
                origin.y: _image.height / 2.0
                axis {
                    x: 0
                    y: 1
                    z: 0
                }
                angle: delegateItem.PathView.iconAngle
            }
        }
    }

    Path {
        id: coverFlowPath
        startX: 0
        startY: coverflow.height / 2

        PathAttribute {
            name: "iconZ"
            value: 0
        }
        PathAttribute {
            name: "iconAngle"
            value: 70
        }
        PathAttribute {
            name: "iconScale"
            value: 0.6
        }
        PathLine {
            x: coverflow.width / 2
            y: coverflow.height / 2
        }

        PathAttribute {
            name: "iconZ"
            value: 100
        }
        PathAttribute {
            name: "iconAngle"
            value: 0
        }
        PathAttribute {
            name: "iconScale"
            value: 1.0
        }

        PathLine {
            x: coverflow.width
            y: coverflow.height / 2
        }
        PathAttribute {
            name: "iconZ"
            value: 0
        }
        PathAttribute {
            name: "iconAngle"
            value: -70
        }
        PathAttribute {
            name: "iconScale"
            value: 0.6
        }
        PathPercent {
            value: 1.0
        }
    }
}
