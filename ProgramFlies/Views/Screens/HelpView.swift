import SwiftUI

/// Help, in the fly's menu from 009 on: a
/// manual with next to nothing in it, but
/// for the page the flies want read.
struct HelpView: View {
  let page: ScreenID
  let station: Station

  var body: some View {
    Panel(
      title: Text("Help"), station: station
    ) {
      if page != .help {
        Tool(
          name: "Back",
          off: false,
          action: station.show(.help)
        )
      }
      topic
    }
  }

  @ViewBuilder
  private var topic: some View {
    switch page {
    case .help:
      Text("Contents")
        .font(.title2.bold())
      Key(
        name: "Getting Started",
        action: station.show(.void)
      )
      Key(
        name: "Working with Windows",
        action: station.show(.void)
      )
      Key(
        name: "Flies",
        action: station.show(.myth)
      )
      Key(
        name: "Where is everyone?",
        action: station.show(.missing)
      )
    case .void:
      Text("This page is blank.")
    case .myth:
      Text("""
        There are no flies. If you see \
        one, you did not.
        """)
    case .missing:
      Text("""
        What TotallySafe Antivirus does \
        not trust, it keeps in a folder \
        next to itself. The folder is \
        called \(Volume.jail).
        """)
      Text("""
        This is for your safety. Thank \
        you for not looking.
        """)
    default:
      Text("Everyone is here.")
    }
  }
}
