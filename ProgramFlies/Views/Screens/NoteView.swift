import SwiftUI

struct NoteView: View {
  let station: Station

  var body: some View {
    Panel(
      title: "Shift note", station: station
    ) {
      Text("Blackwater Point")
        .font(.title2.bold())
      Text("14 OCT 1998   /   23:17")
        .font(.footnote.monospaced())
      Divider()
      Text("""
        I cut power to the tower at 23:17. \
        I watched every dial go dead.
        """)
      Text("""
        So how did we record a voice \
        after that?
        """)
      Text("""
        Find the relay that carried it. \
        Send its three digits through \
        Terminal.
        """)
      Text("— Jo, night operator")
        .italic()
    }
  }
}
