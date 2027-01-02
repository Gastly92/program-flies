@testable import ProgramFlies

/// One of Solitaire's deals, played to
/// the end: a tap a letter. `s` is the
/// stock, `w` what was drawn, `f` a
/// suit's home and a digit a pile.
enum Deal {
  /// Which of the deals it is.
  static let nth = 28
  static let taps = """
    4f5f6fsssswfswfsssssssssssssssssssss \
    wfssssssssssssswfssswf4f0fsswf4f2f2f \
    ssssssssssssswf2f1fssswf6fsssssssssw \
    fswfsswfsssssssssswf6fswfssssssswf64 \
    6f56303f1fssssswf313fsssssw5sssssw5s \
    ssw0sssw0505f5f4f0f4f5f0f6fssssswfss \
    swfssswfswf646f0f0f4f0f0f4f1fwf
    """

  /// Where a letter taps.
  static func spot(
    _ letter: Character
  ) -> Solitaire.Spot {
    switch letter {
    case "s":
      .stock
    case "w":
      .waste
    case "f":
      .home
    default:
      .pile(letter.wholeNumberValue ?? 0)
    }
  }
}
