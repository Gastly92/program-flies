import SwiftUI

/// The robot by the clock: it wants its
/// key, then to be installed. After that
/// it mostly complains about the flies.
struct RobotView: View {
  /// Observed: typing the key changes no
  /// page.
  @ObservedObject var station: Station

  var body: some View {
    let glad = station.page == .helper
    Panel(
      title: Text("Attention"),
      station: station
    ) {
      Sprite(
        asset: glad ? "Glad" : "Robot",
        size: 84
      )
      .fullWidth()
      switch station.page {
      case .helper:
        Text("""
          Thank you. I can be installed now.
          """)
        Key(
          name: "Install",
          action: station.show(.wiring)
        )
        Key(
          name: "Cancel",
          action: station.close
        )
      case .chat:
        Text("""
          There are FLIES in this \
          computer. This is not in my \
          manual.
          """)
        Key(
          name: "OK", action: station.close
        )
      default:
        question
      }
    }
  }

  @ViewBuilder
  private var question: some View {
    if station.page == .wrong {
      Text("""
        That is not it. I checked twice.
        """)
      Text("""
        It is in the license agreement. I \
        have still not read it.
        """)
    } else {
      Text("""
        Your product key has expired, and \
        the FLIES have eaten the sticker \
        with the new one.
        """)
      Text("""
        There is a copy in the license \
        agreement. I have not read it. \
        Nobody has.
        """)
    }
    TextField(
      "Product key",
      text: $station.code,
      prompt: Text("Product key")
        .foregroundStyle(.gray)
    )
    .textInputAutocapitalization(.characters)
    .autocorrectionDisabled()
    .onSubmit(station.enter)
    .foregroundStyle(Chrome.ink)
    .tint(Chrome.title)
    .padding(12)
    .background(.white)
    .border(Chrome.ink)
    .testID("key")
    Key(name: "OK", action: station.enter)
  }
}
