WorkerScript.onMessage = function (msg) {
    var i = 0
    var length = msg.addrList.length
    msg.model.clear()

    for (i = 0; i < length; i++) {
        msg.model.append({
                             "addr": msg.addrList[i],
                             "name": msg.nameList[i],
                             "signal": msg.signalList[i]
                         })
    }

    msg.model.sync()
}
