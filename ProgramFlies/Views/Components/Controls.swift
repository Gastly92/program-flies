import SwiftUI

struct Key: View {
  let name: LocalizedStringKey
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      Text(name)
        .padding(.horizontal, 12)
        .frame(minHeight: 44)
        .fullWidth()
        .raised()
    }
  }
}

/// A small, flat button for a window's
/// lesser tools. It is still a full row
/// tall to the finger.
struct Chip: View {
  let name: LocalizedStringKey
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      Text(name)
        .font(.caption.monospaced())
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .overlay {
          Rectangle()
            .stroke(Chrome.ink.opacity(0.4))
        }
        .frame(minHeight: 44)
        .contentShape(Rectangle())
    }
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
