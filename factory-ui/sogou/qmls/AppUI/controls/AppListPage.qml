import QtQuick 2.0

AppPage {
    property var model
    property alias listView: list
    property alias delegate: parent.delegate

    AppListView {
        id: list
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        model: parent.model
        delegate: AppRowDelegate {}
    }
}
