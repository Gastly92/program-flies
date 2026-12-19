import SwiftUI

struct ScreenHost: View {
  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    ScrollView {
      window
        .padding(18)
        .fullWidth(.leading)
    }
    .id(station.page)
    .font(.body.monospaced())
    .buttonStyle(.plain)
    .background {
      Wallpaper(
        second: station.volume.installed
      )
      .ignoresSafeArea()
      if station.page == .swarm, !reduced {
        SwarmView(step: station.step)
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
    case .desktop, .second:
      DesktopView(station: station)
    case .setup, .installing, .ready:
      WizardView(station: station)
    case .root, .history, .live, .archive:
      ExplorerView(station: station)
    case .note, .picture, .original,
      .package, .solution:
      DocumentView(station: station)
    case .swarm:
      LevelBadge(second: true)
    }
  }
}
