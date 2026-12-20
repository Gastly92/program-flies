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
