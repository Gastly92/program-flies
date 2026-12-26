import SwiftUI

/// A window of the free antivirus. Each
/// closes its own way, and some the flies
/// carry off.
struct PopupView: View {
  let page: ScreenID
  /// Observed: one pop-up changes what it
  /// says without the page changing.
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: Text("TotallySafe Antivirus"),
      station: station,
      closable: page.closable
    ) {
      Sprite(asset: "Shield", size: 44)
      words
    }
  }

  @ViewBuilder
  private var words: some View {
    switch page {
    case .nag:
      Text("""
        3,000,000 problems found. \
        Buy the full version.
        """)
    case .plea:
      Text("""
        Your memory is 99 percent dusty.
        """)
    case .doubt:
      Text("""
        Your mouse is lonely. Buy it a \
        friend.
        """)
    case .surely:
      Text("""
        Are you sure? This window has \
        feelings.
        """)
      Key(
        name: "No",
        action: station.show(.doubt)
      )
      Key(
        name: "Yes",
        action: station.quit(.doubt)
      )
    case .maze:
      maze
    case .fine:
      fine
    case .stuck:
      Text("""
        This window cannot be closed. It \
        is for your own safety.
        """)
    case .loot:
      Text("""
        Flies detected. Remove for $99.
        """)
    case .swag:
      Text("""
        Your clock is wrong. Fix for $5.
        """)
    default:
      Text("You are user 1,000,000!")
    }
  }

  /// Two loud buttons that do nothing
  /// good, and a quiet one that closes.
  @ViewBuilder
  private var maze: some View {
    Text(station.pitch)
    let bid = station.haggle
    Key(name: "YES!!", action: bid)
    Key(name: "OK!!!", action: bid)
    Button(action: station.quit(.maze)) {
      Text(verbatim: "[x]")
        .font(.footnote.monospaced())
        .frame(minWidth: 44, minHeight: 44)
        .contentShape(Rectangle())
    }
    .accessibilityLabel(Text("Close"))
    .testID("odd")
    .fullWidth(.trailing)
  }

  /// Small print, with the way out at the
  /// very end of it.
  private var fine: some View {
    ScrollView {
      VStack(
        alignment: .leading, spacing: 12
      ) {
        Text("Terms of protection")
          .font(.headline.monospaced())
        License.fine
          .font(.footnote.monospaced())
        Key(
          name: "Close",
          action: station.quit(.fine)
        )
        .testID("leave")
      }
      .wrapsText()
      .padding(10)
    }
    .frame(height: 170)
    .background(.white)
    .border(Chrome.ink)
    .testID("print")
  }
}

extension License {
  /// What nobody reads, again.
  @ViewBuilder
  static var fine: some View {
    Text("""
      1. Protection is provided as is, \
      where is, if it is.
      """)
    Text("""
      2. Problems found may include \
      problems we brought with us.
      """)
    Text("""
      3. The full version is the same \
      version, but fuller.
      """)
    Text("""
      4. Flies are not covered. Flies are \
      never covered.
      """)
    Text("""
      5. This window closes for readers \
      who reach the end. Hello, reader.
      """)
  }
}
