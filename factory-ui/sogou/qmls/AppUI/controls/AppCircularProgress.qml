import QtQuick 2.9

Canvas {
    id: canvas
    antialiasing: true

    property color primaryColor: "#AAAAAA"
    property color secondaryColor: "#FFFFFF"

    property real centerWidth: width / 2
    property real centerHeight: height / 2
    property real lineWidth: 5
    property real radius: Math.min(canvas.width - lineWidth,
                                   canvas.height - lineWidth) / 2

    property real minimumValue: 0
    property real maximumValue: 1.0
    property real currentValue: 0.3

    property real angle: (currentValue - minimumValue) / (maximumValue - minimumValue) * 2 * Math.PI

    property real angleOffset: -Math.PI / 2

    signal clicked

    onPrimaryColorChanged: requestPaint()
    onSecondaryColorChanged: requestPaint()
    onMinimumValueChanged: requestPaint()
    onMaximumValueChanged: requestPaint()
    onCurrentValueChanged: requestPaint()

    onPaint: {
        var ctx = getContext("2d")
        ctx.save()
        ctx.clearRect(0, 0, canvas.width, canvas.height)

        ctx.beginPath()
        ctx.lineWidth = lineWidth
        ctx.strokeStyle = primaryColor
        ctx.arc(canvas.centerWidth, canvas.centerHeight, canvas.radius,
                angleOffset + canvas.angle, angleOffset + 2 * Math.PI)
        ctx.stroke()

        ctx.beginPath()
        ctx.lineWidth = lineWidth
        ctx.strokeStyle = canvas.secondaryColor
        ctx.arc(canvas.centerWidth, canvas.centerHeight, canvas.radius,
                canvas.angleOffset, canvas.angleOffset + canvas.angle)
        ctx.stroke()

        ctx.restore()
    }
}
