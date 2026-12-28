import SwiftUI

struct Key: View {
  let name: Text
  let action: () -> Void

  init(
    name: LocalizedStringKey,
    action: @escaping () -> Void
  ) {
    self.init(
      text: Text(name), action: action
    )
  }

  /// A button named by something that is
  /// never translated, like a folder.
  init(
    text: Text,
    action: @escaping () -> Void
  ) {
    name = text
    self.action = action
  }

  var body: some View {
    Button(action: action) {
      name
        .padding(.horizontal, 12)
        .frame(minHeight: 44)
        .fullWidth()
        .raised()
    }
    .dimmed()
  }
}

/// A button on a window's toolbar. It
/// greys out where it has nothing to
/// act on.
struct Tool: View {
  let name: LocalizedStringKey
  let off: Bool
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      Text(name)
        .padding(.horizontal, 9)
        .frame(minHeight: 44)
        .raised()
    }
    .dimmed()
    .disabled(off)
    .opacity(off ? 0.45 : 1)
  }
}

/// A bar that fills over a page's 32
/// steps.
struct Meter: View {
  let step: Int

  var body: some View {
    GeometryReader { box in
      Chrome.title
        .frame(
          width: box.size.width
            * CGFloat(step) / 32
        )
    }
    .frame(height: 18)
    .padding(3)
    .background(.white)
    .border(Chrome.ink)
  }
}

/// How much of the disk something takes,
/// as a slice of a pie that sweeps open
/// when it first shows. `still` draws it
/// open at once.
struct Pie: View {
  let share: Double
  @State private var open: Bool

  init(share: Double, still: Bool) {
    self.share = share
    _open = State(initialValue: still)
  }

  var body: some View {
    Circle()
      .inset(by: 16)
      .trim(from: 0, to: open ? share : 0)
      .stroke(Chrome.glow, lineWidth: 32)
      .rotationEffect(.degrees(-90))
      .background(Chrome.title, in: Circle())
      .overlay {
        Circle()
          .stroke(Chrome.ink, lineWidth: 2)
      }
      .frame(width: 64, height: 64)
      .animation(
        .easeOut(duration: 0.9), value: open
      )
      .onAppear { open = true }
      .accessibilityHidden(true)
  }
}

struct Sprite: View {
  let asset: String
  let size: CGFloat

  var body: some View {
    Image(decorative: asset)
      .resizable()
      .interpolation(.none)
      .scaledToFit()
      .frame(width: size, height: size)
      .accessibilityHidden(true)
  }
}
