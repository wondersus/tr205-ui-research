import QtQuick 2.9

Item {
    id: rollingText

    // 设置文字颜色
    property alias color: content.color

    // 设置文字样式
    property alias font: content.font

    // 设置文字水平方向的对齐方式
    property alias horizontalAlignment: content.horizontalAlignment

    // 设置文字显示的高度
    property alias paintedHeight: content.textHeight

    // 设置文字显示的宽度
    property alias paintedWidth: content.textWidth

    // 设置文字的文本内容
    property string text: ""

    // 指向文本对象的引用
    readonly property alias textItem: content

    // 设置文字竖直方向的对齐方式
    property alias verticalAlignment: content.verticalAlignment

    // 设置文字的折行方式
    property alias wrapMode: content.wrapMode

    // 在滚动显示的时候对currentText的文本进行分隔，默认值是 50
    property int separatorPixel: 50

    // 设置滚动的速度，单位是毫秒，默认值是 50
    property int interval: 50

    property bool running: true

    signal lineLaidOut(var line)
    signal linkActivated(string link)
    signal linkHovered(string link)

    function doLayout() {
        content.doLayout()
    }

    function linkAt(x, y) {
        content.linkAt(x, y)
    }

    width: 100
    height: 62
    clip: true

    AppText {
        id: content
        width: parent.width
        height: parent.height
        textWidth: paintedWidth
        onLineLaidOut: rollingText.lineLaidOut(line)
        onLinkActivated: rollingText.linkActivated(link)
        onLinkHovered: rollingText.linkHovered(link)
        maximumLineCount: 1
        textFormat: Text.RichText
        color: "#000000"
    }

    AppText {
        id: contentCopy
        x: content.width
        visible: content.textWidth > rollingText.width
        width: parent.width
        height: parent.height
        baseUrl: content.baseUrl
        color: content.color
        elide: content.elide
        font: content.font
        fontSizeMode: content.fontSizeMode
        horizontalAlignment: content.horizontalAlignment
        lineHeight: content.lineHeight
        lineHeightMode: content.lineHeightMode
        linkColor: content.linkColor
        maximumLineCount: content.maximumLineCount
        minimumPixelSize: content.minimumPixelSize
        minimumPointSize: content.minimumPointSize
        renderType: content.renderType
        style: content.style
        text: content.text
        textFormat: content.textFormat
        verticalAlignment: content.verticalAlignment
        wrapMode: content.wrapMode
        onLineLaidOut: rollingText.lineLaidOut(line)
        onLinkActivated: rollingText.linkActivated(link)
        onLinkHovered: rollingText.linkHovered(link)

        property bool contentMoving: false
        property bool contentCopyMoving: false

        function update() {
            content.x = 0
            contentCopy.x = content.textWidth
            contentMoving = rollingText.visible
                    && content.textWidth > rollingText.width
            if (!rollingText.visible) {
                contentCopyMoving = false
            }
        }
    }

    Timer {
        id: timer
        interval: rollingText.interval
        repeat: true
        running: rollingText.running && rollingText.visible
                 && content.textWidth > rollingText.width
        onTriggered: {
            if (contentCopy.contentMoving) {
                if (content.x > -content.textWidth - separatorPixel) {
                    content.x -= 1
                    if (content.x === Math.round(
                                rollingText.width - separatorPixel - content.textWidth - 0.5)) {
                        contentCopy.x = rollingText.width
                        contentCopy.contentCopyMoving = true
                    }
                } else {
                    contentCopy.contentMoving = false
                }
            }

            if (contentCopy.contentCopyMoving) {
                if (contentCopy.x > -content.textWidth - separatorPixel) {
                    contentCopy.x -= 1
                    if (contentCopy.x === Math.round(
                                rollingText.width - separatorPixel - content.textWidth - 0.5)) {
                        content.x = rollingText.width
                        contentCopy.contentMoving = true
                    }
                } else {
                    contentCopy.contentCopyMoving = false
                }
            }
        }
    }

    function htmlToPlain(html) {
        html = html.replace(/<style([\s\S]*?)<\/style>/gi, '')
        html = html.replace(/<script([\s\S]*?)<\/script>/gi, '')
        html = html.replace(/<\/div>/ig, ' ')
        html = html.replace(/<\/li>/ig, ' ')
        html = html.replace(/<li>/ig, '  *  ')
        html = html.replace(/<\/ul>/ig, ' ')
        html = html.replace(/<\/p>/ig, ' ')
        html = html.replace(/<br\s*[\/]?>/gi, " ")
        html = html.replace(/<[^>]+>/ig, '')
        html = html.replace(/\n/ig, ' ')
        html = html.replace(/\t/ig, ' ')
        return html
    }

    onTextChanged: {
        var txt = htmlToPlain(text)
        content.text = txt
    }

    onVisibleChanged: {
        contentCopy.update()
    }

    onPaintedWidthChanged: {
        contentCopy.update()
    }

    onWidthChanged: {
        contentCopy.update()
    }
}
