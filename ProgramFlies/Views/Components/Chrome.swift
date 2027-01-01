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
  /// Paint's inks. The first is paper.
  static let inks = [
    Color.white, ink, alarm, title,
  ]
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
  /// Observed: on 009 every title changes
  /// back while windows are open.
  @ObservedObject var station: Station
  /// Some pop-ups have no Close.
  var closable = true
  /// What stays in view under the part
  /// that scrolls, above the keyboard.
  var foot: AnyView?
  @ViewBuilder
  let content: Content
  @Environment(\.foldable)
  private var foldable

  var body: some View {
    VStack(spacing: 0) {
      HStack {
        heading
        Spacer()
        if closable, foldable {
          knob(
            "_", "Minimize", station.stow
          )
          .testID("minimize")
        }
        if closable {
          knob("X", "Close", station.close)
            .testID("close")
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
      if let foot {
        foot
          .padding(.horizontal, 16)
          .padding(.bottom, 16)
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

  /// The title. On 009 they all say the
  /// same, until the robot is out.
  private var heading: some View {
    let lost = station.volume.captive
    return (lost ? Text("Help") : title)
      .font(.headline.monospaced())
      .foregroundStyle(.white)
      .wrapsText()
      .testID("title")
  }

  /// A square button on the title bar.
  private func knob(
    _ mark: String,
    _ name: LocalizedStringKey,
    _ action: @escaping () -> Void
  ) -> some View {
    Button(action: action) {
      Text(verbatim: mark)
        .bold()
        .frame(width: 40, height: 40)
        .raised()
    }
    .accessibilityLabel(Text(name))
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
