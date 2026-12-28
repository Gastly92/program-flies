/// Magic 101: what the wizard in the
/// clock asks before he sets it. Its
/// answers are what 001 to 007 taught.
extension ScreenID {
  /// Which of a question's three answers
  /// is right, counted from 0. Other
  /// pages have none.
  var spell: Int? {
    switch self {
    case .planet, .knock:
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
    case .planet:
      .knock
    case .knock:
      .naming
    case .naming:
      .banish
    default:
      nil
    }
  }
}
