import ScreenJumps
import SwiftUI

/// Shows the game (`Station`): where the
/// app starts, and each screen state UI
/// and snapshot tests open directly.
struct ScreenHost: View {
  @State private var screen: ScreenID
  @State private var station: Station
  /// For UI tests: hidden buttons, one a
  /// screen, that show it afresh without
  /// relaunching the app (`screenJumps`).
  let jumpable: Bool

  init(
    station: Station,
    screen: ScreenID,
    jumpable: Bool
  ) {
    _station = State(initialValue: station)
    _screen = State(initialValue: screen)
    self.jumpable = jumpable
  }

  var body: some View {
    Game(station: station).screenJumps(
      jumpable,
      screen: shown
    ) {
      station = AppLaunch.reset(for: $0)
    }
  }

  /// The screen the jumps show. Spelled
  /// out, as Periphery counts a property
  /// used only as `$screen` as unused.
  private var shown: Binding<ScreenID> {
    Binding {
      screen
    } set: {
      screen = $0
    }
  }
}

/// The desktop, its window and the
/// taskbar, as `station` has them.
private struct Game: View {
  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    ZStack {
      if station.page.dark {
        RestartView(station: station)
      } else if station.page == .screen {
        SaverView(station: station)
      } else {
        desk
      }
    }
    .font(.body.monospaced())
    .buttonStyle(.plain)
    .task(id: station.page) {
      await station.animate(reduced: reduced)
    }
  }

  private var desk: some View {
    let level = station.volume.level
    let flying = station.page.sequel
      == station.volume.home
    return ZStack(alignment: .topLeading) {
      VStack(
        alignment: .leading, spacing: 18
      ) {
        if flying {
          LevelBadge(level: level)
        } else {
          Button(action: station.ask) {
            LevelBadge(level: level)
          }
          .testID("level")
          DesktopView(station: station)
        }
      }
      .padding(18)
      pane
    }
    .frame(
      maxWidth: .infinity,
      maxHeight: .infinity,
      alignment: .topLeading
    )
    .clipped()
    .onGeometryChange(
      for: CGSize.self,
      of: \.size,
      action: station.fit
    )
    .safeAreaInset(
      edge: .bottom, spacing: 0
    ) {
      if level > 2 {
        Taskbar(station: station)
      }
    }
    .background {
      Wallpaper(level: level)
        .ignoresSafeArea()
      if flying, !reduced {
        SwarmView(
          step: station.step,
          level: level - 1,
          dark: station.page == .reveal
        )
        .ignoresSafeArea()
        .accessibilityHidden(true)
      }
    }
  }

  /// The window opens over the icons,
  /// under the level (an unseen copy of
  /// the badge keeps that room at any
  /// text size), and follows its title
  /// bar anywhere it still fits.
  private var pane: some View {
    VStack(spacing: 6) {
      LevelBadge(
        level: station.volume.level
      )
      .hidden()
      window
        .padding(.leading, 18)
    }
    .padding([.top, .leading], 18)
    .padding([.trailing, .bottom], 14)
    .onGeometryChange(
      for: CGSize.self,
      of: \.size,
      action: station.frame
    )
    .offset(station.place)
    .id(station.page)
  }

  /// The window over the desktop: one at
  /// a time for now.
  @ViewBuilder
  private var window: some View {
    switch station.page {
    case .desktop, .second, .third, .start,
      .pest, .swarm, .scatter, .sweep,
      .fourth, .flurry, .fifth, .tools,
      .halting, .booting, .sixth, .suite,
      .reveal, .gale, .seventh, .screen:
      EmptyView()
    case .setup, .installing, .ready,
      .upgrade, .fitting, .fitted, .bin,
      .binning, .binned, .sweeper, .loading,
      .loaded, .saver, .saving, .stored:
      WizardView(station: station)
    case .root, .programs, .history,
      .shelf, .archive, .annals, .replica,
      .jar, .stacks, .vault, .mirror,
      .depot, .cellar, .twin, .loft,
      .larder, .trio, .mound, .attic,
      .quad:
      ExplorerView(station: station)
    case .trash, .emptied, .heap:
      BinView(station: station)
    case .game, .crowded, .cleared:
      SweeperView(station: station)
    case .menu:
      MenuView(station: station)
    case .rename, .facts, .drive:
      PropertiesView(station: station)
    case .denied, .fault, .present, .full,
      .settled, .confirm, .reset, .lost,
      .owned, .dump, .again, .busy:
      NoticeView(station: station)
    case .note, .memo, .closing, .original,
      .copy, .picture, .dusk, .package,
      .relic, .solution, .outcome, .junk,
      .finale, .hint, .midnight, .husk,
      .crate, .result, .tidy, .sunrise,
      .jotting, .shell, .casing, .verdict,
      .pending, .frost, .notice, .peel,
      .rind, .pith, .finding, .mess,
      .blank, .notes, .leaves, .smudge,
      .stub, .chip, .shard, .scrap,
      .answer:
      DocumentView(station: station)
    }
  }
}
