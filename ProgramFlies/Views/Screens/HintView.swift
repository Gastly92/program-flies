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
        Button(
          "Another hint",
          action: station.show(.clue)
        )
        .padding(12)
        .raised()
      } else if station.page == .clue {
        Text("""
          Type LOG in Terminal. Match the \
          late tape number to its relay.
          """)
        Button(
          "Reveal answer",
          action: station.show(.answer)
        )
        .padding(12)
        .raised()
      } else {
        Text("""
          Send \(station.archive.answer) \
          in Terminal.
          """)
      }
    }
  }
}
