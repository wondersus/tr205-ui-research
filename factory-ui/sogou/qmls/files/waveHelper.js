function SiriWave(canvas) {
    this.K = 2
    this.F = 6
    this.speed = 0.5
    this.noise = 0
    this.phase = 0

    this.width = canvas.width
    this.height = canvas.height
    this.MAX = (this.height / 2) - 4

    this.canvas = canvas
    this.ctx = canvas.getContext('2d')

    this.run = false

    this.frontColor = this.ctx.createLinearGradient(0, 30, 320, 30)
    this.frontColor.addColorStop(0, 'rgba(13,13,18,0.5)')
    this.frontColor.addColorStop(0.33, 'rgba(10,222,255,1)')
    this.frontColor.addColorStop(0.66, 'rgba(10,222,255,1)')
    this.frontColor.addColorStop(1, 'rgba(13,13,18,0.5)')

    this.middleColor = this.ctx.createLinearGradient(0, 30, 320, 30)
    this.middleColor.addColorStop(0, 'rgba(13,13,18,0.5)')
    this.middleColor.addColorStop(0.33, 'rgba(10,222,255,0.5)')
    this.middleColor.addColorStop(0.66, 'rgba(10,222,255,0.5)')
    this.middleColor.addColorStop(1, 'rgba(13,13,18,0.5)')

    this.behideColor = this.ctx.createLinearGradient(0, 30, 320, 30)
    this.behideColor.addColorStop(0, 'rgba(13,13,18,0.2)')
    this.behideColor.addColorStop(0.33, 'rgba(10,222,255,0.2)')
    this.behideColor.addColorStop(0.66, 'rgba(10,222,255,0.2)')
    this.behideColor.addColorStop(1, 'rgba(13,13,18,0.2)')
}

SiriWave.prototype = {
    "_globalAttenuationFn": function (x) {
        return Math.pow(this.K * 4 / (this.K * 4 + Math.pow(x, 4)), this.K * 2)
    },
    "_drawLine": function (attenuation, color, width) {
        this.ctx.moveTo(0, 0)
        this.ctx.beginPath()
        this.ctx.strokeStyle = color
        this.ctx.lineWidth = width || 1
        var x, y
        for (var i = -this.K; i <= this.K; i += 0.01) {
            x = this.width * ((i + this.K) / (this.K * 2))
            y = this.height / 2 + this.noise * this._globalAttenuationFn(
                        i) * (1 / attenuation) * Math.sin(
                        this.F * i - this.phase)
            this.ctx.lineTo(x, y)
        }
        this.ctx.stroke()
    },
    "_clear": function () {
        this.ctx.globalCompositeOperation = 'destination-out'
        this.ctx.fillRect(0, 0, this.width, this.height)
        this.ctx.globalCompositeOperation = 'source-over'
    },
    "_draw": function () {
        if (!this.run)
            return

        this.phase = (this.phase + this.speed) % (Math.PI * 64)
        this._clear()

        this._drawLine(-2, this.behideColor, 1)
        this._drawLine(0, this.middleColor, 1)
        this._drawLine(1, this.frontColor, 1)

        this.canvas.requestAnimationFrame(this._draw.bind(this), 1000)
    },
    "_stop": function () {
        this.phase = 0
        this._clear()
    },
    "start": function () {
        if (this.run)
            return

        this.phase = 0
        this.run = true
        this._draw()
    },
    "stop": function () {
        this.run = false
        this.noise = 0
        this._stop()
    },
    "setNoise": function (v) {
        this.noise = Math.min(v, 1) * this.MAX
    },
    "setSpeed": function (v) {
        this.speed = v
    },
    "set": function (noise, speed) {
        this.setNoise(noise)
        this.setSpeed(speed)
    }
}
