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

/// The desktop, its windows and the
/// taskbar, as `station` has them.
private struct Game: View {
  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    ZStack {
      if station.page.dark {
        RestartView(station: station)
      } else {
        desk
      }
    }
    .font(.body.monospaced())
    .buttonStyle(.plain)
    .task(id: station.cue) {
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
      ForEach(station.sheets, id: \.app) {
        Sheet(pane: $0, station: station)
      }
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
}

/// What a window shows.
struct Inside: View {
  let page: ScreenID
  let station: Station

  var body: some View {
    switch page {
    case .setup, .installing, .ready,
      .upgrade, .fitting, .fitted, .bin,
      .binning, .binned, .sweeper, .loading,
      .loaded, .wiring, .wired, .quack,
      .dosing, .dosed, .easel, .priming,
      .primed:
      WizardView(
        page: page, station: station
      )
    case _ where page.folder:
      ExplorerView(
        page: page, station: station
      )
    case .trash:
      BinView(station: station)
    case .game:
      SweeperView(station: station)
    case .paint:
      PaintView(station: station)
    case _ where page.app == .mage:
      MageView(
        page: page, station: station
      )
    case _ where page.app == .robot:
      RobotView(
        page: page, station: station
      )
    case .menu:
      MenuView(station: station)
    case .rename:
      PropertiesView(station: station)
    case .levels:
      LevelsView(station: station)
    case .denied, .fault, .full, .confirm,
      .reset, .erase, .lost, .busy, .hectic,
      .taskbarExe, .antivirusExe, .unset:
      NoticeView(station: station)
    case _ where page.popup:
      PopupView(
        page: page, station: station
      )
    default:
      // Every file.
      DocumentView(
        page: page, station: station
      )
    }
  }
}
