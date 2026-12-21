import SwiftUI

/// A dialog with one message and OK.
struct NoticeView: View {
  let station: Station

  var body: some View {
    Panel(
      title: Text(title), station: station
    ) {
      message
      if station.page == .confirm {
        Key(
          name: "Delete",
          action: station.purge
        )
        Key(
          name: "Cancel",
          action: station.back
        )
      } else {
        Key(name: "OK", action: station.back)
      }
    }
  }

  private var title: LocalizedStringKey {
    let page = station.page
    let file = page == .denied
      || page == .confirm
    return file ? "File Explorer" : "Setup"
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
    case .confirm:
      Text("Delete \(Volume.junk)?")
      Text("""
        There is no Recycle Bin. This \
        cannot be undone.
        """)
    default:
      Text("Access denied.")
    }
  }
}
