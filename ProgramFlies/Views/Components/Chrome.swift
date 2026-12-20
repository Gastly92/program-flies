import SwiftUI

enum Chrome {
  static let ink = Color(
    red: 0.06, green: 0.09, blue: 0.19
  )
  static let plate = Color(
    red: 0.8, green: 0.82, blue: 0.84
  )
  static let glow = Color(
    red: 1, green: 0.86, blue: 0.41
  )
  static let title = Color(
    red: 0.14, green: 0.19, blue: 0.47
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
  let title: Text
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
      .gesture(grip)
      ViewThatFits(in: .vertical) {
        inside
        ScrollView { inside }
      }
    }
    .padding(4)
    .raised()
    .background {
      Chrome.ink.opacity(0.6)
        .offset(x: 5, y: 5)
    }
  }

  /// Dragging the title bar moves the
  /// window.
  private var grip: some Gesture {
    DragGesture(coordinateSpace: .global)
      .onChanged(
        station.drag(\.translation)
      )
      .onEnded(station.drop())
  }

  /// A window too long for the screen
  /// scrolls inside itself.
  private var inside: some View {
    VStack(
      alignment: .leading, spacing: 16
    ) {
      content
    }
    .wrapsText()
    .padding(16)
    .fullWidth(.leading)
  }

  private var heading: some View {
    title
      .font(.headline.monospaced())
      .foregroundStyle(.white)
      .wrapsText()
      .testID("title")
  }

  private var close: some View {
    Button(action: station.close) {
      Text("Close")
        .padding(.horizontal, 9)
        .frame(minHeight: 44)
        .raised()
    }
    .testID("close")
  }
}
