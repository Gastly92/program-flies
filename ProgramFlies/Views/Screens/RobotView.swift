import SwiftUI

/// The robot by the clock: it wants its
/// key, then to be activated. After that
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
        Thank you. I can be activated now.
        """)
      Key(
        name: "Activate",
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

  /// What it has to say once activated.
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
    case .thanks:
      Text("""
        Your windows have their names \
        back. That was me. I had no other \
        way to call. Thank you. I will \
        deny having said that.
        """)
    default:
      Text("""
        Someone put Help in the menu. It \
        was not me. I have counted \
        everyone, and there is nobody \
        left it could be.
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
        My product key has expired, and \
        the FLIES have hidden the new \
        one.
        """)
      Text("""
        They like the license agreement. \
        I have not read it. Nobody has.
        """)
    }
    HStack {
      field
      Tool(
        name: "OK",
        off: station.keyless,
        action: station.enter
      )
      .testID("enter")
    }
  }

  /// The key's field. OK sits beside it,
  /// so the keyboard never covers it.
  private var field: some View {
    TextField(
      "Product key",
      text: $station.code,
      prompt: Text("Product key")
        .foregroundStyle(.gray)
    )
    .textInputAutocapitalization(.characters)
    .autocorrectionDisabled()
    .submitLabel(.done)
    .onSubmit(station.enter)
    .foregroundStyle(Chrome.ink)
    .tint(Chrome.title)
    .padding(12)
    .background(.white)
    .border(Chrome.ink)
    .testID("key")
  }
}
