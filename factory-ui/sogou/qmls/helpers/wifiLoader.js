function hasSaved(savedList, ssid) {
    var length = savedList.length
    var isSaved = false
    var i = 0

    for (i = 0; i < length; i++) {
        if (savedList[i] === ssid) {
            isSaved = true
            break
        }
    }

    return isSaved
}

function calSignalLevel(sigNum) {
    var signalLevel
    if (sigNum >= -55)
        signalLevel = 1
    else if ((sigNum < -55) && (sigNum >= -70))
        signalLevel = 2
    else if ((sigNum < -70) && (sigNum >= -90))
        signalLevel = 3
    else
        signalLevel = 4

    return signalLevel
}

function updateModel(savedList, savedModel, otherModel, allModel, ssid, type, sigNum) {
    var level = calSignalLevel(sigNum)

    if (hasSaved(savedList, ssid)) {
        savedModel.append({
                              "ssid": ssid,
                              "type": type,
                              "level": level,
                              "signal": sigNum
                          })
    } else {
        otherModel.append({
                              "ssid": ssid,
                              "type": type,
                              "level": level,
                              "signal": sigNum
                          })
    }

    allModel.append({
                        "ssid": ssid,
                        "type": type,
                        "level": level,
                        "signal": sigNum
                    })
}

WorkerScript.onMessage = function (msg) {
    var i = 0
    var length = msg.ssidList.length

    msg.savedModel.clear()
    msg.otherModel.clear()
    msg.allModel.clear()

    for (i = 0; i < length; i++) {
        updateModel(msg.savedList, msg.savedModel, msg.otherModel,
                    msg.allModel, msg.ssidList[i], msg.typeList[i],
                    msg.signalList[i])
    }

    msg.savedModel.sync()
    msg.otherModel.sync()
    msg.allModel.sync()
}
