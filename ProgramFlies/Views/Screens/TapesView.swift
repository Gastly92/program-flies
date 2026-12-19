import SwiftUI

struct TapesView: View {
  let station: Station

  var body: some View {
    Panel(title: "Tapes", station: station) {
      Text("14 OCT 1998")
        .font(.headline.monospaced())
      Text("Incoming recordings")
      ForEach(
        station.archive.tapes, id: \.file
      ) { tape in
        HStack {
          Text("Tape \(tape.file)")
          Spacer()
          Text(verbatim: tape.time)
        }
        .padding(10)
        .background(.white)
      }
      Text("All times local")
        .font(.footnote)
    }
  }
}
