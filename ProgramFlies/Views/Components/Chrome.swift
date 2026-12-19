import SwiftUI

enum Chrome {
  static let ink = Color(
    red: 0.06, green: 0.09, blue: 0.19
  )
  static let plate = Color(
    red: 0.8, green: 0.82, blue: 0.84
  )
  static let title = Color(
    red: 0.14, green: 0.19, blue: 0.47
  )
  static let phosphor = Color(
    red: 0.58, green: 1, blue: 0.83
  )
}

extension View {
  func raised() -> some View {
    foregroundStyle(Chrome.ink)
      .background(Chrome.plate)
      .padding([.leading, .top], 2)
      .background(.white)
      .padding([.trailing, .bottom], 2)
      .background(Chrome.ink)
  }
}

struct Panel<Content: View>: View {
  let title: LocalizedStringKey
  let station: Station
  @ViewBuilder
  let content: Content

  var body: some View {
    VStack(spacing: 0) {
      HStack {
        heading
        Spacer()
        close
      }
      .fullWidth(.leading)
      .padding(5)
      .background(Chrome.title.gradient)
      VStack(
        alignment: .leading, spacing: 16
      ) {
        content
      }
      .wrapsText()
      .padding(16)
      .fullWidth(.leading)
    }
    .padding(4)
    .raised()
    .background {
      Chrome.ink.opacity(0.6)
        .offset(x: 5, y: 5)
    }
  }

  private var heading: some View {
    Text(title)
      .font(.headline.monospaced())
      .foregroundStyle(.white)
      .wrapsText()
  }

  private var close: some View {
    Button(action: station.show(.desktop)) {
      Text("Close")
        .padding(.horizontal, 9)
        .frame(minHeight: 44)
        .raised()
    }
    .testID("close")
  }
}
