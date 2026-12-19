import SwiftUI

/// A dialog with one message and OK.
struct NoticeView: View {
  let station: Station

  var body: some View {
    Panel(title: title, station: station) {
      message
      Key(name: "OK", action: station.back)
    }
  }

  private var title: LocalizedStringKey {
    station.page == .denied
      ? "File Explorer" : "Setup"
  }

  @ViewBuilder
  private var message: some View {
    switch station.page {
    case .fault:
      Text("""
        Cannot find \
        C:\\Program Files\\TASKBAR.DAT.
        """)
      Text("Setup cannot continue.")
    case .present:
      Text("""
        The taskbar is already \
        installed.
        """)
    default:
      Text("Access denied.")
    }
  }
}
