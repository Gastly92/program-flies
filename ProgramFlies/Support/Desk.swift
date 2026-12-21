import CoreGraphics

/// Where a dragged window may go.
enum Desk {
  /// A window `size` tall, dragged by
  /// `pull` from `spot`, kept wholly on
  /// screen in `room`. It starts under
  /// the level and never goes above it;
  /// sideways there is only a margin.
  static func clamp(
    _ spot: CGSize,
    plus pull: CGSize,
    size: CGSize,
    in room: CGSize
  ) -> CGSize {
    let drop = max(
      0, room.height - size.height
    )
    let across = spot.width + pull.width
    let down = spot.height + pull.height
    return CGSize(
      width: min(max(across, -32), 10),
      height: min(max(down, 0), drop)
    )
  }
}

/// Where the open window sits: how far
/// it has been dragged from where
/// windows start.
struct Slot {
  private(set) var place = CGSize.zero
  private var anchor = CGSize.zero
  private var room = CGSize.zero
  private var pane = CGSize.zero

  /// Remembers how much room windows
  /// have. When it shrinks, as under
  /// the keyboard, the window moves back
  /// wholly into view.
  mutating func fit(_ size: CGSize) {
    room = size
    move(by: .zero)
    drop()
  }

  /// Remembers how big the open window
  /// is, and keeps it wholly in view.
  mutating func frame(_ size: CGSize) {
    pane = size
    move(by: .zero)
    drop()
  }

  mutating func move(by pull: CGSize) {
    place = Desk.clamp(
      anchor,
      plus: pull,
      size: pane,
      in: room
    )
  }

  /// The window stays where it is let go.
  mutating func drop() {
    anchor = place
  }

  /// The next window opens where windows
  /// start.
  mutating func settle() {
    place = .zero
    anchor = .zero
  }
}
