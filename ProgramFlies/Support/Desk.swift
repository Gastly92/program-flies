import CoreGraphics

/// Where a dragged window may go.
enum Desk {
  /// A window `size` tall, dragged by
  /// `pull` from `spot`, kept wholly on
  /// screen in `room`. It starts under
  /// the level and never goes above it.
  /// Sideways there is a margin, and
  /// whatever room a narrow one leaves.
  static func clamp(
    _ spot: CGSize,
    plus pull: CGSize,
    size: CGSize,
    in room: CGSize
  ) -> CGSize {
    let drop = max(
      0, room.height - size.height
    )
    let slack = max(
      0, room.width - size.width
    )
    let across = spot.width + pull.width
    let down = spot.height + pull.height
    return CGSize(
      width: min(
        max(across, -32), 10 + slack
      ),
      height: min(max(down, 0), drop)
    )
  }
}

/// Where a window sits: how far it is
/// from where windows start.
struct Slot {
  private(set) var place: CGSize
  private var anchor: CGSize
  private var room: CGSize
  private var pane = CGSize.zero

  /// A window that opens at `spot`, with
  /// `room` for windows as far as that is
  /// known.
  init(at spot: CGSize, in room: CGSize) {
    place = spot
    anchor = spot
    self.room = room
  }

  /// Remembers how much room windows
  /// have. When it shrinks, as under
  /// the keyboard, the window moves back
  /// wholly into view.
  mutating func fit(_ size: CGSize) {
    room = size
    move(by: .zero)
    drop()
  }

  /// Remembers how big the window is,
  /// and keeps it wholly in view.
  mutating func frame(_ size: CGSize) {
    pane = size
    move(by: .zero)
    drop()
  }

  /// Until the room is known, a window
  /// stays where it was put.
  mutating func move(by pull: CGSize) {
    guard room != .zero else {
      return
    }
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
}

/// An open window: the program it belongs
/// to (`ScreenID.app`), the page it shows
/// and where it sits.
struct Pane {
  let app: ScreenID
  var page: ScreenID
  var slot: Slot
  /// Its turn among the windows opened,
  /// which orders the taskbar.
  let born: Int
  /// Minimized: only its taskbar button
  /// shows.
  var folded = false
}
