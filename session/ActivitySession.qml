pragma Singleton

import QtQuick
import ".." as Plugin

Plugin.ActivityController {
  id: session

  // A bar can instantiate the widget on several displays. All of those
  // widgets share one sampler and one history.
  property var clients: []
  readonly property var openClient: clients.find(client => client.opened) || null
  readonly property var barClient: clients.find(client => !!client.bar) || null
  readonly property var settingsClient: openClient || barClient

  active: !!settingsClient
  panelVisible: !!openClient && !openClient.settingsOpen
  expanded: panelVisible && openClient.expanded
  gpuOnBar: clients.some(client => client.bar && client.gpuOnBar)
  settings: settingsClient ? settingsClient.settings : ({})
  processPowerEnabled: settingsClient ? settingsClient.powerEstimatesEnabled : false

  function addClient(client) {
    clients = clients.concat([client])
  }

  function removeClient(client) {
    clients = clients.filter(item => item !== client)
  }
}
