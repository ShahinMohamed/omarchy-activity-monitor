import QtQuick
import qs.Commons
import qs.Ui

// Metrics and compact layouts adapted from Omarchy Sysmon (MIT).
WidgetButton {
  id: button

  property string layout: "stacked"
  property string topMetric: "cpu"
  property string bottomMetric: "memory"
  property bool showNetwork: true
  property var values: ({})
  property var warnings: ({})
  property real download: 0
  property real upload: 0
  readonly property bool stacked: layout === "stacked" || (vertical && layout === "line")
  readonly property bool showRates: showNetwork && !vertical && layout !== "compact"
  readonly property real indicatorWidth: (stacked ? block : line).implicitWidth
  readonly property var icons: ({
    cpu: "\u{f0ee0}", memory: "\u{f035b}", gpu: "\u{f08ae}",
    disk: "\u{f02ca}", temperature: "\u{f050f}"
  })
  readonly property var shownMetrics: layout === "compact" ? [topMetric] : [topMetric, bottomMetric]
  readonly property bool hiddenWarning: Object.keys(warnings).some(key =>
    shownMetrics.indexOf(key) < 0 && !(key === "temperature" && shownMetrics.indexOf("cpu") >= 0))

  labelVisible: false
  hasVisualContent: true
  horizontalMargin: stacked ? 7.5 : 8.5
  fixedWidth: vertical ? -1 : Math.ceil(indicatorWidth + scaledHorizontalMargin * 2)

  function metricText(key) {
    return icons[key] + " " + String(values[key] || "—").padStart(4)
  }

  function rate(bytes) {
    let amount = Math.max(0, Math.round(bytes))
    let units = ["B", "K", "M", "G", "T"]
    let unit = 0
    while (amount >= 99.5 && unit < units.length - 1) {
      amount /= 1024
      unit++
    }
    if (unit > 0 && amount < 0.995)
      return "." + String(Math.max(1, Math.round(amount * 100))).padStart(2, "0") + units[unit]
    return (unit > 0 && amount < 9.95 ? amount.toFixed(1) : Math.round(amount)) + units[unit]
  }

  function metricColor(key) {
    return hiddenWarning || warnings[key] || (key === "cpu" && warnings.temperature)
      ? activeColor : foreground
  }

  Column {
    id: block
    anchors.centerIn: parent
    anchors.verticalCenterOffset: -Style.space(2)
    visible: button.stacked
    spacing: -1

    Repeater {
      model: button.stacked ? 2 : 0

      BarLabel {
        required property int index
        readonly property string metric: index === 0 ? button.topMetric : button.bottomMetric
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: 9
        color: button.metricColor(metric)
        text: button.metricText(metric) + (button.showRates
          ? "  " + (index === 0 ? "↓" : "↑")
            + button.rate(index === 0 ? button.download : button.upload).padStart(4)
          : "")
      }
    }
  }

  Row {
    id: line
    anchors.centerIn: parent
    visible: !button.stacked
    spacing: Style.space(14)

    Repeater {
      model: button.stacked ? 0 : button.layout === "compact" ? 1 : button.showRates ? 4 : 2

      BarLabel {
        required property int index
        readonly property string metric: index === 0 ? button.topMetric : button.bottomMetric
        color: index < 2 ? button.metricColor(metric) : button.foreground
        text: index < 2 ? button.metricText(metric)
          : (index === 2 ? "↓" : "↑") + button.rate(index === 2 ? button.download : button.upload).padStart(4)
      }
    }
  }

  component BarLabel: Text {
    textFormat: Text.PlainText
    font.family: button.fontFamily
    font.pixelSize: Math.max(9, Math.round(button.fontSize * 0.85))
    renderType: Text.NativeRendering
  }
}
