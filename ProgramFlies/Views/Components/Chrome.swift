import SwiftUI

enum Chrome {
  static let ink = Color(
    red: 0.06, green: 0.09, blue: 0.19
  )
  static let plate = Color(
    red: 0.8, green: 0.82, blue: 0.84
  )
  static let shade = Color(
    red: 0.47, green: 0.51, blue: 0.57
  )
  static let glow = Color(
    red: 1, green: 0.86, blue: 0.41
  )
  static let alarm = Color(
    red: 0.75, green: 0.16, blue: 0.13
  )
  static let note = Color(
    red: 1, green: 0.99, blue: 0.86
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
  /// Some pop-ups have no Close.
  var closable = true
  @ViewBuilder
  let content: Content

  var body: some View {
    VStack(spacing: 0) {
      HStack {
        heading
        Spacer()
        if closable {
          close
        }
      }
      .fullWidth(.leading)
      .padding(5)
      .background(Chrome.title.gradient)
      .gesture(grip)
      Snug {
        ScrollView { inside }
          .scrollBounceBehavior(.basedOnSize)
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
  /// scrolls inside itself (`Snug`).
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

/// Gives a scrolling area the height of
/// what is inside it, up to the room
/// there is. It is one view either way:
/// swapping a plain view for a scrolling
/// one when the keyboard took room made
/// a field inside lose the keyboard.
struct Snug: Layout {
  func sizeThatFits(
    proposal: ProposedViewSize,
    subviews: Subviews,
    cache _: inout ()
  ) -> CGSize {
    let free = ProposedViewSize(
      width: proposal.width, height: nil
    )
    let whole = subviews[0]
      .sizeThatFits(free)
    let most = proposal
      .replacingUnspecifiedDimensions(
        by: whole
      )
      .height
    return CGSize(
      width: whole.width,
      height: min(whole.height, most)
    )
  }

  func placeSubviews(
    in bounds: CGRect,
    proposal _: ProposedViewSize,
    subviews: Subviews,
    cache _: inout ()
  ) {
    subviews[0].place(
      at: bounds.origin,
      proposal: ProposedViewSize(bounds.size)
    )
  }
}
