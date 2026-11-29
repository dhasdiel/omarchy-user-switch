import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Panel {
  id: root
  moduleName: "daniel.user-switch"
  ipcTarget: "daniel.user-switch"
  manageIpc: false

  readonly property string targetUser: setting("targetUser", "")
  readonly property bool hasTargetUser: targetUser !== ""
  readonly property string helperPath: decodeURIComponent(Qt.resolvedUrl("switch-user.sh").toString().replace(/^file:\/\//, ""))

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  function switchToTargetUser() {
    if (!root.hasTargetUser || switchProc.running) return
    root.close()
    switchProc.running = true
  }

  ShellIpc {
    target: "daniel.user-switch"

    function open() { root.open() }
    function close() { root.close() }
    function show() { root.open() }
    function hide() { root.close() }
    function toggle() { root.toggle() }
  }

  Process {
    id: switchProc
    command: ["/bin/sh", root.helperPath, root.targetUser]
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: ""
    tooltipText: strings.t("tooltip")
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.LeftButton) root.toggle()
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(280))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    content: PanelKeyCatcher {
      id: keyCatcher
      anchors.fill: parent
      implicitHeight: column.implicitHeight
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }

      Column {
        id: column
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        spacing: Style.space(12)

        Text {
          width: parent.width
          textFormat: Text.PlainText
          text: strings.t("panel.title")
          color: root.bar ? root.bar.foreground : Commons.Color.foreground
          font.family: root.bar ? root.bar.fontFamily : Style.font.family
          font.pixelSize: Style.font.title
          font.bold: true
          elide: Text.ElideRight
        }

        Text {
          width: parent.width
          textFormat: Text.PlainText
          text: root.hasTargetUser ? strings.t("panel.body").arg(root.targetUser) : strings.t("panel.missingTarget")
          color: root.bar ? Qt.darker(root.bar.foreground, 1.35) : Commons.Color.foreground
          font.family: root.bar ? root.bar.fontFamily : Style.font.family
          font.pixelSize: Style.font.body
          wrapMode: Text.WordWrap
        }

        Button {
          width: parent.width
          iconText: ""
          text: root.hasTargetUser ? strings.t("panel.switch").arg(root.targetUser) : strings.t("panel.switchMissing")
          enabled: root.hasTargetUser
          foreground: root.bar ? root.bar.foreground : Commons.Color.foreground
          fontFamily: root.bar ? root.bar.fontFamily : Style.font.family
          bordered: true
          onClicked: root.switchToTargetUser()
        }

        Button {
          width: parent.width
          text: strings.t("panel.cancel")
          foreground: root.bar ? root.bar.foreground : Commons.Color.foreground
          fontFamily: root.bar ? root.bar.fontFamily : Style.font.family
          bordered: true
          onClicked: root.close()
        }
      }
    }
  }
}
