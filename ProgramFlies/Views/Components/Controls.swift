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
