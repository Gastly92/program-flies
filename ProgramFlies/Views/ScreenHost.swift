import ScreenJumps
import SwiftUI
import UIKit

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
  @Environment(
    \.accessibilityVoiceOverEnabled
  )
  private var spoken
  @Environment(\.scenePhase)
  private var phase

  var body: some View {
    let alert = phase == .active && !spoken
    return ZStack {
      if station.page.dark {
        RestartView(station: station)
      } else {
        // Off under the screen saver, so
        // a field there lets go of the
        // keyboard.
        desk
          .disabled(station.asleep)
          .accessibilityHidden(
            station.asleep
          )
      }
      if station.asleep {
        SaverView(station: station)
      }
    }
    .simultaneousGesture(
      DragGesture(minimumDistance: 0)
        .onChanged { _ in station.stir() },
      including: station.drowsy
        ? .all : .subviews
    )
    .onReceive(
      station.objectWillChange
    ) { _ in
      station.stir()
    }
    .onReceive(
      NotificationCenter.default.publisher(
        for: UIResponder
          .keyboardWillShowNotification
      ),
      perform: station.key(true)
    )
    .onReceive(
      NotificationCenter.default.publisher(
        for: UIResponder
          .keyboardWillHideNotification
      ),
      perform: station.key(false)
    )
    .task(id: alert) {
      await station.watch(alert: alert)
    }
    .font(.body.monospaced())
    .buttonStyle(.plain)
    .task(id: station.cue) {
      await station.animate(reduced: reduced)
    }
  }

  /// The mark of a solved level, or of
  /// one played again, and the level's
  /// badge: side by side, or the badge
  /// below when the text is too large.
  @ViewBuilder
  private var marks: some View {
    if let tag = station.tag {
      Button(action: station.show(tag)) {
        Tag(page: tag)
      }
      .testID("tag")
    }
    Button(action: station.ask) {
      LevelBadge(level: station.volume.spot)
    }
    .testID("level")
  }

  private var desk: some View {
    let level = station.volume.spot
    let fog = station.volume.captive
    let flying = station.page.sequel
      == station.volume.home
    return ZStack(alignment: .topLeading) {
      VStack(
        alignment: .leading, spacing: 18
      ) {
        if flying {
          LevelBadge(level: level)
        } else {
          ViewThatFits(in: .horizontal) {
            HStack(alignment: .top) {
              marks
            }
            VStack(alignment: .leading) {
              marks
            }
          }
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
      if station.volume.level > 2,
        !station.keyed {
        Taskbar(station: station)
      }
    }
    .background {
      Wallpaper(
        level: level,
        fog: fog,
        // The flies get the whole phone.
        still: station.frozen || flying
      )
        .ignoresSafeArea()
      if flying, !reduced {
        SwarmView(
          from: station.left ?? level - 1,
          dark: station.page == .reveal,
          station: station
        )
        .ignoresSafeArea()
        .accessibilityHidden(true)
      }
    }
    // Nothing takes a tap while a level
    // changes. The flies' strips cover the
    // screen, and took UI tests' jumps too.
    .allowsHitTesting(!flying)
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
      .primed, .snooze, .dozing, .dozed,
      .gift, .dealing, .dealt:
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
    case .cards:
      SolitaireView(station: station)
    case _ where page.app == .mage:
      MageView(
        page: page, station: station
      )
    case _ where page.app == .robot:
      RobotView(
        page: page, station: station
      )
    case _ where page.app == .help:
      HelpView(
        page: page, station: station
      )
    case .terminal:
      TerminalView(station: station)
    case .dossier:
      DossierView(station: station)
    case .menu:
      MenuView(station: station)
    case .rename:
      PropertiesView(station: station)
    case .levels:
      LevelsView(station: station)
    case .denied, .fault, .full, .confirm,
      .reset, .erase, .lost, .busy, .hectic,
      .solved, .replay, .depart,
      .explorerExe, .taskbarExe,
      .antivirusExe, .unset,
      .refused, .jailed:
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
