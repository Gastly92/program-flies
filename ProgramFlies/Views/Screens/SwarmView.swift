import SwiftUI

/// Flies push the old scene away in
/// strips, one after another, revealing
/// the next. 010's room is dark behind
/// them, until someone turns on the
/// lights.
struct SwarmView: View {
  /// The level that begins.
  let level: Int
  /// After the restart: the dark screen
  /// goes, not the old scene.
  let dark: Bool
  /// Held still a third of the way, for
  /// pictures.
  let frozen: Bool

  var body: some View {
    GeometryReader { box in
      Strips(
        size: box.size,
        level: level,
        dark: dark,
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
  private var start = Date()
  private var frames = 0

  init(level: Int?, size: CGSize) {
    image = level.map {
      Wallpaper(
        level: $0, fog: false, still: true
      )
      .flat(size)
    }
  }

  /// Seconds since the flies set off. They
  /// wait for the first frames, which take
  /// longest: the new scene is drawn then,
  /// and time lost there was a jump.
  func time(_ now: Date) -> Double {
    frames += 1
    if frames < 4 {
      start = now
    }
    return now.timeIntervalSince(start)
  }
}

/// Moves with the clock and not with the
/// game, so only this is drawn again, and
/// a slow phone skips a frame instead of
/// taking longer.
private struct Strips: View {
  let size: CGSize
  let level: Int
  let frozen: Bool
  @StateObject private var old: Backdrop

  init(
    size: CGSize,
    level: Int,
    dark: Bool,
    frozen: Bool
  ) {
    self.size = size
    self.level = level
    self.frozen = frozen
    _old = StateObject(
      wrappedValue: Backdrop(
        level: dark ? nil : level - 1,
        size: size
      )
    )
  }

  var body: some View {
    TimelineView(
      .animation(paused: frozen)
    ) { tick in
      let time = frozen
        ? Station.glide(level) * 0.45
        : old.time(tick.date)
      ZStack(alignment: .topLeading) {
        if level > 9 {
          Lights(
            size: size,
            lit: Station.lit(time)
          )
        }
        ForEach(0..<12, id: \.self) { row in
          strip(row, time)
        }
        ForEach(0..<12, id: \.self) { row in
          fly(row, time)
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

  /// Every other strip goes left.
  private func side(_ row: Int) -> CGFloat {
    row.isMultiple(of: 2) ? 1 : -1
  }

  private func strip(
    _ row: Int, _ time: Double
  ) -> some View {
    let height = size.height / 12
    let top = height * CGFloat(row)
    let way = side(row)
    let far = CGFloat(
      Station.pushed(row, time)
    )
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
      .overlay(
        alignment: way > 0
          ? .leading : .trailing
      ) {
        shadow(way)
      }
      .offset(
        x: way * far * size.width, y: top
      )
  }

  /// What a strip casts behind it on the
  /// new scene, so it looks lifted.
  private func shadow(
    _ way: CGFloat
  ) -> some View {
    LinearGradient(
      colors: [
        .black.opacity(0),
        .black.opacity(0.4),
      ],
      startPoint: way > 0
        ? .leading : .trailing,
      endPoint: way > 0
        ? .trailing : .leading
    )
    .frame(width: 18)
    .offset(x: way * -18)
  }

  /// The fly that pushes a strip, just out
  /// of sight until it does.
  private func fly(
    _ row: Int, _ time: Double
  ) -> some View {
    let height = size.height / 12
    let way = side(row)
    let far = CGFloat(
      Station.pushed(row, time)
    )
    let edge = way > 0 ? 0 : size.width
    let nth = CGFloat(row)
    let bob = sin(
      CGFloat(time) * 22 + nth * 2
    ) * 5
    return Sprite(asset: "Bug", size: 34)
      .position(
        x: edge
          + way * (far * size.width - 17),
        y: height * (nth + 0.5) + bob
      )
  }
}

/// 010's room, dark until the chandelier
/// lights it from there outward.
private struct Lights: View {
  let size: CGSize
  /// From 0, dark, to 1.
  let lit: Double

  var body: some View {
    let reach = CGFloat(lit)
      * size.height * 1.3 + 1
    ZStack {
      glow(
        [Chrome.ink.opacity(0), Chrome.ink],
        from: reach * 0.4,
        to: reach
      )
      .opacity(min(0.94, (1 - lit) * 3))
      glow(
        [
          Chrome.glow,
          Chrome.glow.opacity(0),
        ],
        from: 0,
        to: reach * 0.6
      )
      .opacity(sin(lit * .pi) * 0.45)
    }
  }

  private func glow(
    _ colors: [Color],
    from inner: CGFloat,
    to outer: CGFloat
  ) -> some View {
    RadialGradient(
      colors: colors,
      center: lamp,
      startRadius: inner,
      endRadius: outer
    )
  }

  /// Where the chandelier hangs: 32 down
  /// in a picture of 144 by 240 that
  /// stands on the foot of the screen.
  private var lamp: UnitPoint {
    let zoom = min(
      size.width / 144, size.height / 240
    )
    let below = zoom * 208 / size.height
    return UnitPoint(x: 0.5, y: 1 - below)
  }
}
