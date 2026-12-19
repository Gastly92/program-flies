import SwiftUI

struct ScreenHost: View {
  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    GeometryReader { box in
      screen(height: box.size.height)
    }
  }

  private func screen(
    height: CGFloat
  ) -> some View {
    let level = station.volume.level
    let flying = station.page == .swarm
      || station.page == .scatter
    return VStack(spacing: 0) {
      VStack(
        alignment: .leading, spacing: 18
      ) {
        LevelBadge(level: level)
        DesktopView(
          station: station, height: height
        )
        .opacity(flying ? 0 : 1)
        .accessibilityHidden(flying)
      }
      .padding([.top, .horizontal], 18)
      .fullWidth(.leading)
      pane
    }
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
    .overlay { arrow }
    .simultaneousGesture(
      SpatialTapGesture()
        .onEnded(station.aim(\.location))
    )
    .task(id: station.page) {
      await station.animate(reduced: reduced)
    }
  }

  /// The window scrolls by itself, below
  /// the level and the icons, so those
  /// stay in view and in use however
  /// long the window is.
  private var pane: some View {
    ScrollView {
      window
        .padding(18)
        .fullWidth(.leading)
    }
    .id(station.page)
  }

  /// The arrow shows where a tap landed,
  /// its tip on the spot, then fades.
  private var arrow: some View {
    Sprite(asset: "Arrow", size: 22)
      .position(station.cursor)
      .offset(x: 11, y: 11)
      .opacity(station.pointing ? 1 : 0)
      .animation(
        reduced ? nil : station.fade,
        value: station.pointing
      )
      .allowsHitTesting(false)
  }

  /// The window over the desktop: one at
  /// a time for now.
  @ViewBuilder
  private var window: some View {
    switch station.page {
    case .desktop, .second, .third, .start,
      .pest, .swarm, .scatter:
      EmptyView()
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
    case .note, .memo, .closing, .original,
      .copy, .picture, .dusk, .package,
      .relic, .solution, .outcome:
      DocumentView(station: station)
    }
  }
}
