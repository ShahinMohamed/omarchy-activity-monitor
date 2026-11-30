import QtQuick
import qs.Commons
import qs.Commons as Commons

Canvas {
  id: root

  property var values: []
  property var secondaryValues: []
  property var times: []
  readonly property real span: times.length > 1 ? times[times.length - 1] - times[0] : 0
  readonly property int hoverIndex: {
    if (!hover.hovered || width <= 0 || !times.length || times.length !== values.length) return -1
    const target = times[0] + span * hover.point.position.x / width
    let index = 0
    while (index + 1 < times.length && target > (times[index] + times[index + 1]) / 2) ++index
    return index
  }
  function xFor(i) {
    return span > 0 ? width * (times[i] - times[0]) / span : width
  }
  HoverHandler { id: hover }
  Rectangle {
    visible: root.hoverIndex >= 0
    x: visible ? Math.min(root.width - width, root.xFor(root.hoverIndex)) : 0
    width: 1
    height: root.height
    color: root.lineColor
  }
  onTimesChanged: requestPaint()
  property color lineColor: Commons.Color.accent
  property color fillColor: Util.alpha(lineColor, 0.12)
  property color secondaryColor: Commons.Color.muted
  property real ceiling: 0

  antialiasing: true

  onValuesChanged: requestPaint()
  onSecondaryValuesChanged: requestPaint()
  onSecondaryColorChanged: requestPaint()
  onLineColorChanged: requestPaint()
  onFillColorChanged: requestPaint()
  onCeilingChanged: requestPaint()
  onWidthChanged: requestPaint()
  onHeightChanged: requestPaint()

  onPaint: {
    var context = getContext("2d")
    context.clearRect(0, 0, width, height)

    var points = Array.isArray(values) ? values : []
    if (points.length !== times.length || points.length === 0 || width <= 0 || height <= 0) return

    var secondary = secondaryValues.length === points.length ? secondaryValues : []
    var maximum = Number(ceiling)
    if (!isFinite(maximum) || maximum <= 0) {
      maximum = 1
      for (var i = 0; i < points.length; i++) {
        var candidate = Number(points[i])
        if (isFinite(candidate)) maximum = Math.max(maximum, candidate)
        var other = Number(secondary[i])
        if (isFinite(other)) maximum = Math.max(maximum, other)
      }
      maximum *= 1.12
    }

    context.lineWidth = Math.max(1, Style.spaceReal(1.25))
    context.lineJoin = "round"
    context.lineCap = "round"

    const midline = secondary.length ? height / 2 : height
    function drawSeries(series, direction, stroke, fill) {
      const amplitude = Math.max(1, (secondary.length ? height / 2 : height) - context.lineWidth)
      let start = -1
      for (let i = 0; i <= series.length; i++) {
        const hasValue = i < series.length && series[i] !== null && isFinite(series[i])
        if (hasValue) {
          const x = Math.min(width - context.lineWidth / 2, xFor(i))
          const fraction = Math.max(0, Math.min(1, series[i] / maximum))
          const y = midline + direction * Math.max(context.lineWidth / 2, fraction * amplitude)
          if (start < 0) {
            start = i
            context.beginPath()
            context.moveTo(x, y)
          } else context.lineTo(x, y)
        } else if (start >= 0) {
          if (start === i - 1) {
            const x = Math.min(width - context.lineWidth / 2, xFor(start))
            const fraction = Math.max(0, Math.min(1, series[start] / maximum))
            const y = midline + direction * Math.max(context.lineWidth / 2, fraction * amplitude)
            context.lineTo(Math.max(0, x - context.lineWidth), y)
          }
          context.strokeStyle = stroke
          context.stroke()
          context.lineTo(xFor(i - 1), midline)
          context.lineTo(xFor(start), midline)
          context.closePath()
          context.fillStyle = fill
          context.fill()
          start = -1
        }
      }
    }

    drawSeries(points, -1, lineColor, fillColor)
    if (secondary.length)
      drawSeries(secondary, 1, secondaryColor, Util.alpha(secondaryColor, 0.14))
  }
}
