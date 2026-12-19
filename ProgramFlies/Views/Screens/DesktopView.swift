import SwiftUI

struct DesktopView: View {
  let station: Station

  var body: some View {
    VStack(
      alignment: .leading, spacing: 26
    ) {
      LevelBadge(
        second: station.volume.installed
      )
      if station.volume.installed {
        Button(action: station.show(.root)) {
          icon("Folder", "File Explorer")
        }
        .testID("explorer")
      } else {
        Button(action: station.show(.note)) {
          icon("Memo", "README.TXT")
        }
        .testID("note")
        setup
      }
    }
    .foregroundStyle(.white)
  }

  private var setup: some View {
    let launch = station.show(.setup)
    return icon("Disk", "SETUP.EXE")
      .onTapGesture(
        count: 2, perform: launch
      )
      .accessibilityElement(
        children: .combine
      )
      .accessibilityAddTraits(.isButton)
      .accessibilityAction(.default, launch)
      .accessibilityAction(
        named: Text("Open"), launch
      )
      .testID("setup")
  }

  private func icon(
    _ image: String,
    _ name: LocalizedStringKey
  ) -> some View {
    VStack(spacing: 6) {
      Image(decorative: image)
        .resizable()
        .interpolation(.none)
        .frame(width: 56, height: 56)
        .accessibilityHidden(true)
      Text(name)
        .font(.subheadline.monospaced())
        .wrapsText()
        .padding(4)
        .background(Chrome.ink)
    }
    .frame(minWidth: 104)
    .contentShape(Rectangle())
  }
}
