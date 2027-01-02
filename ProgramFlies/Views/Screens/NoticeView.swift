import SwiftUI

/// A dialog with one message and OK. Start
/// Over asks twice, at one height.
struct NoticeView: View {
  let station: Station

  var body: some View {
    Panel(
      title: Text(title), station: station
    ) {
      Steady(
        page: station.page,
        words: message,
        keys: buttons
      )
    }
  }

  @ViewBuilder
  private func buttons(
    _ page: ScreenID
  ) -> some View {
    switch page {
    case .confirm:
      Key(
        name: "Delete",
        action: station.purge
      )
      cancel
    case .reset:
      Key(
        name: "Start Over",
        action: station.show(.erase)
      )
      cancel
    case .erase:
      Key(
        name: "Erase Everything",
        action: station.restart
      )
      cancel
    case .jailed:
      Key(
        name: "Properties",
        action: station.study
      )
      Key(name: "OK", action: station.back)
    default:
      travel(page)
    }
  }

  /// What the mark beside the badge
  /// offers, and a level out of reach.
  @ViewBuilder
  private func travel(
    _ page: ScreenID
  ) -> some View {
    switch page {
    case .solved:
      Key(
        name: "Play Again",
        action: station.replay
      )
      levels
      cancel
    case .replay:
      stop(station.resume)
      levels
      cancel
    case .depart:
      stop(station.depart)
      cancel
    default:
      Key(name: "OK", action: station.back)
    }
  }

  private var levels: some View {
    Key(
      name: "All Levels",
      action: station.ask
    )
  }

  private func stop(
    _ action: @escaping () -> Void
  ) -> some View {
    Key(name: "Stop Replay", action: action)
  }

  private var cancel: some View {
    Key(name: "Cancel", action: station.back)
  }

  private var title: LocalizedStringKey {
    switch station.page {
    case .denied, .confirm, .explorerExe:
      "File Explorer"
    case .reset, .erase, .solved, .replay,
      .depart:
      "Program Flies"
    case .lost:
      "Recycle Bin"
    case .busy:
      "Notepad"
    case .hectic:
      "Updates"
    case .taskbarExe:
      "Taskbar"
    case .antivirusExe:
      "TotallySafe Antivirus"
    default:
      "Setup"
    }
  }

  @ViewBuilder
  private func message(
    _ page: ScreenID
  ) -> some View {
    switch page {
    case .fault:
      Text("Cannot find \(Volume.missing).")
      Text("Setup cannot continue.")
    case .explorerExe:
      Text("""
        File Explorer is already running.
        """)
    case .taskbarExe:
      Text("""
        The taskbar is already running.
        """)
    case .antivirusExe:
      Text("""
        TotallySafe Antivirus is already \
        running.
        """)
      Text("It never stops.")
    case .refused:
      Text("Cannot proceed.")
    case .jailed:
      let file = station.volume.name(
        of: .robotExe
      ) ?? ""
      Text("\(file) cannot run.")
      Text("It is in quarantine.")
    case .unset:
      Text("The date and time are not set.")
      Text("Setup cannot continue.")
    case .full:
      Text("Not enough disk space.")
      Text("""
        Setup needs \
        \(Volume.need, format: .number) \
        bytes.
        """)
    default:
      more(page)
    }
  }

  @ViewBuilder
  private func more(
    _ page: ScreenID
  ) -> some View {
    switch page {
    case .lost:
      Text("Cannot open \(Volume.sweeper).")
      Text("It is in the Recycle Bin.")
    case .busy:
      Text("""
        \(Volume.notes) is open in Notepad.
        """)
    case .hectic:
      Text("Close every window first.")
      Text("""
        Updates cannot be installed \
        while programs are running.
        """)
    case .confirm:
      Text("Delete \(Volume.junk)?")
      Text("""
        There is no Recycle Bin. This \
        cannot be undone.
        """)
    case .reset:
      Text("Start over from Level 001?")
      Text("""
        Everything saved on this device \
        is erased.
        """)
    case .erase:
      Text("Erase everything?")
      Text("""
        Every level, every fly and every \
        note goes. This cannot be undone.
        """)
    default:
      trip(page)
    }
  }

  @ViewBuilder
  private func trip(
    _ page: ScreenID
  ) -> some View {
    switch page {
    case .solved:
      Text("This level is solved.")
      Text("""
        Playing it again saves nothing. \
        The game waits where you left it.
        """)
    case .replay:
      Text("""
        You are playing this level again.
        """)
      Text("""
        Nothing here is saved but the \
        flies and your notes.
        """)
    case .depart:
      Text("""
        Stop the replay and go to Level \
        \(station.wanted)?
        """)
      Text("""
        A replay cannot reach later \
        levels.
        """)
    default:
      Text("Access denied.")
    }
  }
}
