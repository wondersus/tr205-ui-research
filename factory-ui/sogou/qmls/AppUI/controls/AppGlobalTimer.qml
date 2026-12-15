import QtQuick 2.9

Timer {
    id: globalTimer

    property QtObject currentWindow: null
    property int initInterval: 500

    function restartTimer(newWindow) {
        interval = initInterval
        currentWindow = newWindow
        restart()
    }

    function intervalRestartTimer(newInterval, newWindow) {
        interval = newInterval
        currentWindow = newWindow
        restart()
    }

    function isRunning(newWindow) {
        if(currentWindow === newWindow) {
            return running
        }

        return false
    }

    function close(newWindow) {
        if(currentWindow === newWindow) {
            stop()
        }
    }
}
