/// Magic 101: what the wizard in the
/// clock asks before he sets it. Its
/// answers are what 001 to 004 taught.
extension ScreenID {
  /// Which of a question's three answers
  /// is right, counted from 0. Other
  /// pages have none.
  var spell: Int? {
    switch self {
    case .knock:
      1
    case .naming:
      2
    case .banish:
      0
    default:
      nil
    }
  }

  /// The question after this one. The
  /// last has none.
  var lesson: ScreenID? {
    switch self {
    case .knock:
      .naming
    case .naming:
      .banish
    default:
      nil
    }
  }
}

/// Windows the player pages through.
extension ScreenID {
  /// The pages that share this page's
  /// window one after another. It keeps
  /// the height of the tallest.
  /// Most windows have only the one.
  var course: [ScreenID] {
    let courses: [[ScreenID]] = [
      [
        .mage, .knock, .naming, .banish,
        .flunk, .adept,
      ],
      [.robot, .wrong, .helper],
      [.reset, .erase],
    ]
    return courses.first {
      $0.contains(self)
    } ?? [self]
  }
}
