import QtQuick 2.9
import QtGraphicalEffects 1.0

import "../AppUI"

Item {
    id: recordSplRect
    width: AppTheme.currentTheme.var_screen_width
    height: 120

    property alias shaderVisable: mirror.visible
    property int lineHeight: 48
    property int bottomPadding: 1

    ListModel {
        id: splModel
    }

    function addSplData(spl) {
        if (splModel.count >= 320) {
            splModel.remove(160, splModel.count - 160)
        }

        splModel.insert(0, {
                            "value": spl
                        })
    }

    function resetSplData() {
        splModel.clear()
        for (var i = 0; i < 160; ++i) {
            splModel.append({
                                "value": 0
                            })
        }
    }

    Component.onCompleted: {
        for (var i = 0; i < 160; ++i) {
            splModel.append({
                                "value": 0
                            })
        }

        listView.model = splModel
        listView.positionViewAtBeginning()
    }

    Component.onDestruction: {
        splModel.clear()
    }

    ListView {
        id: listView
        anchors.top: parent.top
        width: parent.width
        height: lineHeight + bottomPadding + 12
        spacing: 1

        orientation: Qt.Horizontal
        layoutDirection: Qt.RightToLeft
        cacheBuffer: 0

        interactive: false
        clip: true

        delegate: Item {
            width: 1
            height: lineHeight
            anchors.bottom: parent.bottom
            anchors.bottomMargin: bottomPadding

            Item {
                width: parent.width
                height: parent.height
                anchors.centerIn: parent

                Rectangle {
                    visible: model.value > 0
                    width: parent.width
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    height: (Math.floor(
                                 model.value * parent.height / 2) * 2 + 1)
                    color: AppTheme.currentTheme.color_gray_contrast_strong_dark
                    radius: 0.5
                }
            }
        }
    }

    ShaderEffectSource {
        id: mirror
        width: listView.width
        height: listView.height
        x: listView.x
        y: listView.y + listView.height
        sourceItem: listView
        opacity: 0.8
        transform: Rotation {
            origin.x: mirror.width / 2
            origin.y: mirror.height / 2
            axis.x: 1
            axis.y: 0
            axis.z: 0
            angle: 180
        }
    }

    LinearGradient {
        visible: mirror.visible
        anchors.bottom: mirror.bottom
        width: mirror.width
        height: mirror.height
        gradient: Gradient {
            GradientStop {
                position: 0.0
                color: "#000B0B14"
            }
            GradientStop {
                position: 0.5
                color: "#FF0B0B14"
            }
        }
    }
}
