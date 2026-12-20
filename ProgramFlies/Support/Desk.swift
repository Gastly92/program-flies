import CoreGraphics

/// Where a dragged window may go.
enum Desk {
  /// A window dragged by `pull` from
  /// `spot`, kept where its title bar
  /// can still be reached in `room`.
  static func clamp(
    _ spot: CGSize,
    plus pull: CGSize,
    in room: CGSize
  ) -> CGSize {
    let reach = max(0, room.width - 120)
    let drop = max(0, room.height - 120)
    let across = spot.width + pull.width
    let down = spot.height + pull.height
    return CGSize(
      width: min(max(across, -reach), reach),
      height: min(max(down, -40), drop)
    )
  }
}
