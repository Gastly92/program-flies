import SwiftUI

/// Strips of the old scene lift away
/// behind the flies, revealing the next.
struct SwarmView: View {
  let step: Int
  /// The level being left.
  let level: Int
  /// After the restart: the dark screen
  /// lifts away, not the old scene.
  let dark: Bool

  var body: some View {
    GeometryReader { box in
      let size = box.size
      ForEach(0..<12, id: \.self) { row in
        strip(row, size)
      }
      ForEach(0..<18, id: \.self) { index in
        fly(index, size)
      }
    }
    .clipped()
  }

  @ViewBuilder
  private var scene: some View {
    if dark {
      Color.black
    } else {
      Wallpaper(
        level: level, fog: false, still: true
      )
    }
  }

  private func strip(
    _ row: Int, _ size: CGSize
  ) -> some View {
    let height = size.height / 12
    let top = height * CGFloat(row)
    let delay = row * 7 % 12
    let unit = CGFloat(max(0, step - delay))
      / 19
    let sign: CGFloat = row.isMultiple(of: 2)
      ? 1 : -1
    return scene
      .mask(alignment: .top) {
        Rectangle()
          .frame(height: height + 1)
          .offset(y: top)
      }
      .offset(x: sign * unit * size.width)
  }

  private func fly(
    _ index: Int, _ size: CGSize
  ) -> some View {
    let delay = index * 5 % 10
    let unit = CGFloat(step - delay) / 22
    let row = CGFloat(index * 7 % 18)
    let wave = sin(unit * .pi * 4 + row)
    return Sprite(
      asset: "Bug", size: 22 + row
    )
    .position(
      x: (size.width + 60) * unit - 30,
      y: (row + 0.5) * size.height / 18
        + wave * 24
    )
  }
}
