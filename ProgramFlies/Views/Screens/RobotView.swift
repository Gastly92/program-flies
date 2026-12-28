import SwiftUI

/// The robot by the clock: it wants its
/// key, then to be installed. After that
/// it mostly complains about the flies.
struct RobotView: View {
  let page: ScreenID
  /// Observed: typing the key changes no
  /// page.
  @ObservedObject var station: Station

  var body: some View {
    let glad = page == .helper
    Panel(
      title: Text("Attention"),
      station: station
    ) {
      Sprite(
        asset: glad ? "Glad" : "Robot",
        size: 84
      )
      .fullWidth()
      speech
    }
  }

  @ViewBuilder
  private var speech: some View {
    switch page {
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
    case .robot, .wrong:
      question
    default:
      remark
      Key(name: "OK", action: station.close)
    }
  }

  /// What it has to say once installed.
  private var remark: Text {
    switch page {
    case .chat:
      Text("""
        There are FLIES in this \
        computer. This is not in my \
        manual.
        """)
    case .alarm:
      Text("""
        VIRUS DETECTED. For once it is \
        not the flies. It is the \
        antivirus.
        """)
    case .tally:
      Text("""
        The flies carried three windows \
        away. They took three. I counted. \
        Close the rest. I have no hands.
        """)
    case .skeptic:
      Text("""
        Something lives in the clock. It \
        says it is a wizard. It is a \
        dialog box. I have checked.
        """)
    default:
      Text("""
        You have Paint now. Do not paint \
        the flies. The antivirus is \
        still installed. It is watching. \
        So am I.
        """)
    }
  }

  @ViewBuilder
  private var question: some View {
    if page == .wrong {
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
