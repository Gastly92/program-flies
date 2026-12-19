import SwiftUI

struct ScreenHost: View {
  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    let level = station.volume.level
    let flying = station.page == .swarm
      || station.page == .scatter
    ScrollView {
      window
        .padding(18)
        .fullWidth(.leading)
    }
    .id(station.page)
    .safeAreaInset(
      edge: .bottom, spacing: 0
    ) {
      if level > 2 {
        Taskbar(station: station)
      }
    }
    .font(.body.monospaced())
    .buttonStyle(.plain)
    .background {
      Wallpaper(level: level)
        .ignoresSafeArea()
      if flying, !reduced {
        SwarmView(
          step: station.step,
          level: level - 1
        )
        .ignoresSafeArea()
        .accessibilityHidden(true)
      }
    }
    .task(id: station.page) {
      await station.animate(reduced: reduced)
    }
  }

  @ViewBuilder
  private var window: some View {
    switch station.page {
    case .desktop, .second, .third, .start:
      DesktopView(station: station)
    case .setup, .installing, .ready,
      .upgrade, .fitting, .fitted:
      WizardView(station: station)
    case .root, .programs, .history,
      .shelf, .archive, .annals, .replica:
      ExplorerView(station: station)
    case .menu:
      MenuView(station: station)
    case .rename:
      RenameView(station: station)
    case .denied, .fault, .present:
      NoticeView(station: station)
    case .swarm, .scatter:
      LevelBadge(
        level: station.volume.level
      )
    case .note, .memo, .closing, .original,
      .copy, .picture, .dusk, .package,
      .relic, .solution, .outcome:
      DocumentView(station: station)
    }
  }
}
