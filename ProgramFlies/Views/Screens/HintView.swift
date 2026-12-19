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
          action: station.show(.clue)
        ) {
          Text("Another hint")
            .padding(12)
            .frame(minHeight: 44)
            .raised()
        }
      } else if station.page == .clue {
        Text("""
          Type LOG in Terminal. Match the \
          late tape number to its relay.
          """)
        Button(
          action: station.show(.answer)
        ) {
          Text("Reveal answer")
            .padding(12)
            .frame(minHeight: 44)
            .raised()
        }
      } else {
        Text("""
          Send \(station.archive.answer) \
          in Terminal.
          """)
      }
    }
  }
}
