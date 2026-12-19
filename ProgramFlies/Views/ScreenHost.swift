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
        .scaledToFit()
        .frame(
          maxWidth: .infinity,
          maxHeight: .infinity,
          alignment: .bottom
        )
        .background(
          Color(
            red: 0.078,
            green: 0.125,
            blue: 0.267
          )
        )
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
