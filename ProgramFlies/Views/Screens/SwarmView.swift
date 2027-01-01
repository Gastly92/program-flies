import SwiftUI

/// Strips of the old scene lift away
/// behind the flies, revealing the next.
struct SwarmView: View {
  /// The level that begins.
  let level: Int
  /// After the restart: the dark screen
  /// goes, not the old scene.
  let dark: Bool
  /// Its clock moves the strips, or holds
  /// them still for pictures.
  let station: Station

  var body: some View {
    GeometryReader { box in
      Strips(
        size: box.size,
        level: level,
        dark: dark,
        station: station
      )
      // Another size needs another image.
      .id(box.size.height)
    }
    .clipped()
  }
}

/// The old scene, drawn once.
@MainActor
private final class Backdrop:
  ObservableObject {
  /// None for the dark screen.
  let image: UIImage?

  init(level: Int?, size: CGSize) {
    image = level.map {
      Wallpaper(
        level: $0, fog: false, still: true
      )
      .flat(size)
    }
  }
}

/// Moves with the clock and not with the
/// game, so only this is drawn again, and
/// a slow phone skips a frame instead of
/// taking longer.
private struct Strips: View {
  let size: CGSize
  let level: Int
  let station: Station
  @StateObject private var old: Backdrop

  init(
    size: CGSize,
    level: Int,
    dark: Bool,
    station: Station
  ) {
    self.size = size
    self.level = level
    self.station = station
    _old = StateObject(
      wrappedValue: Backdrop(
        level: dark ? nil : level - 1,
        size: size
      )
    )
  }

  var body: some View {
    TimelineView(
      .animation(paused: station.frozen)
    ) { tick in
      let step = station.frozen
        ? 12
        : Station.flown(
          station.timer.time(tick.date)
        )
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
