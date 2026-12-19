import SwiftUI

struct HintView: View {
  let station: Station

  var body: some View {
    Panel(title: "Hint", station: station) {
      if station.page == .hint {
        Text("""
          Compare the time in the note \
          with the times on the tapes.
          """)
        next("Another hint", .clue)
      } else if station.page == .clue {
        Text("""
          Type LOG in Terminal. Match the \
          late tape number to its relay.
          """)
        next("Reveal answer", .answer)
      } else {
        Text("""
          Send \(station.archive.answer) \
          in Terminal.
          """)
      }
    }
  }

  private func next(
    _ title: LocalizedStringKey,
    _ page: ScreenID
  ) -> some View {
    Button(action: station.show(page)) {
      Text(title)
        .padding(12)
        .frame(minHeight: 44)
        .raised()
    }
  }
}
