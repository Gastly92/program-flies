import SwiftUI

/// A dialog with one message and OK.
struct NoticeView: View {
  let station: Station

  var body: some View {
    Panel(
      title: Text(title), station: station
    ) {
      message
      switch station.page {
      case .confirm:
        Key(
          name: "Delete",
          action: station.purge
        )
        cancel
      case .dump:
        Key(
          name: "Empty",
          action: station.dump
        )
        cancel
      case .reset:
        Key(
          name: "Start Over",
          action: station.restart
        )
        cancel
      default:
        Key(name: "OK", action: station.back)
      }
    }
  }

  private var cancel: some View {
    Key(name: "Cancel", action: station.back)
  }

  private var title: LocalizedStringKey {
    switch station.page {
    case .denied, .confirm:
      "File Explorer"
    case .reset:
      "Program Flies"
    case .lost, .dump:
      "Recycle Bin"
    case .busy:
      "Notepad"
    default:
      "Setup"
    }
  }

  @ViewBuilder
  private var message: some View {
    switch station.page {
    case .fault:
      Text("Cannot find \(Volume.missing).")
      Text("Setup cannot continue.")
    case .present:
      Text("""
        The taskbar is already \
        installed.
        """)
    case .full:
      Text("Not enough disk space.")
      Text("""
        Setup needs \
        \(Volume.need, format: .number) \
        bytes.
        """)
    case .settled:
      Text("""
        The Recycle Bin is already \
        installed.
        """)
    case .lost:
      let file = station.volume.stuffed
        ? Volume.junk : Volume.sweeper
      Text("Cannot open \(file).")
      Text("It is in the Recycle Bin.")
    case .owned:
      Text("""
        Fly Sweeper is already installed.
        """)
    case .again:
      Text("""
        The screen saver is already \
        installed.
        """)
    case .busy:
      Text("""
        \(Volume.notes) is open in Notepad.
        """)
    case .dump:
      Text("Empty the Recycle Bin?")
      Text("This cannot be undone.")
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
    default:
      Text("Access denied.")
    }
  }
}
