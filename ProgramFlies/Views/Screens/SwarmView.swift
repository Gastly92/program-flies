import SwiftUI

/// Strips of the old scene lift away
/// behind the flies, revealing the next.
struct SwarmView: View {
  /// The level being left.
  let level: Int
  /// After the restart: the dark screen
  /// lifts away, not the old scene.
  let dark: Bool
  /// Held still a third of the way, for
  /// pictures.
  let frozen: Bool

  var body: some View {
    GeometryReader { box in
      Strips(
        size: box.size,
        level: dark ? nil : level,
        frozen: frozen
      )
      // Another size needs another image.
      .id(box.size.height)
    }
    .clipped()
  }
}

/// The old scene, drawn once, and when the
/// flies set off with it.
@MainActor
private final class Backdrop:
  ObservableObject {
  /// None for the dark screen.
  let image: UIImage?
  let start: Date

  init(level: Int?, size: CGSize) {
    image = level.map {
      Wallpaper(
        level: $0, fog: false, still: true
      )
      .flat(size)
    }
    start = Date()
  }
}

/// Moves with the clock and not with the
/// game, so only this is drawn again, and
/// a slow phone skips a frame instead of
/// taking longer.
private struct Strips: View {
  let size: CGSize
  let frozen: Bool
  @StateObject private var old: Backdrop

  init(
    size: CGSize, level: Int?, frozen: Bool
  ) {
    self.size = size
    self.frozen = frozen
    _old = StateObject(
      wrappedValue: Backdrop(
        level: level, size: size
      )
    )
  }

  var body: some View {
    TimelineView(
      .animation(paused: frozen)
    ) { tick in
      let step = frozen
        ? 12
        : Station.flown(old.start, tick.date)
      ZStack(alignment: .topLeading) {
        ForEach(0..<12, id: \.self) { row in
          strip(row, step)
        }
        ForEach(0..<18, id: \.self) { nth in
          fly(nth, step)
        }
      }
    }
  }

  @ViewBuilder
  private var scene: some View {
    if let image = old.image {
      Image(uiImage: image)
        .accessibilityHidden(true)
    } else {
      Color.black
    }
  }

  private func strip(
    _ row: Int, _ step: Double
  ) -> some View {
    let height = size.height / 12
    let top = height * CGFloat(row)
    let delay = Double(row * 7 % 12)
    let unit = max(0, step - delay) / 19
    let sign: CGFloat = row.isMultiple(of: 2)
      ? 1 : -1
    return scene
      // The dark has no size of its own.
      .frame(
        width: size.width,
        height: size.height
      )
      .offset(y: -top)
      .frame(
        width: size.width,
        height: height + 1,
        alignment: .top
      )
      .clipped()
      .offset(
        x: sign * unit * size.width, y: top
      )
  }

  private func fly(
    _ index: Int, _ step: Double
  ) -> some View {
    let delay = Double(index * 5 % 10)
    let unit = (step - delay) / 22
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
