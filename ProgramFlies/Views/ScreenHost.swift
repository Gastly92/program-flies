import SwiftUI

struct ScreenHost: View {
  @ObservedObject var station: Station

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
      Image(decorative: "NightCoast")
        .resizable()
        .interpolation(.none)
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
  }

  @ViewBuilder
  private var window: some View {
    switch station.page {
    case .desktop:
      DesktopView(station: station)
    case .note:
      NoteView(station: station)
    case .tapes:
      TapesView(station: station)
    case .terminal, .log, .rejected:
      TerminalView(station: station)
    case .hint, .clue, .answer:
      HintView(station: station)
    case .recovered:
      RecoveredView(station: station)
    }
  }
}
