/// What the README says, level by level.
extension Volume {
  /// This level's README, as it came.
  var hint: String {
    switch level {
    case 6:
      String(localized: """
        The robot by the clock wants \
        something. Nobody ever reads that \
        far.
        """)
    case 7:
      String(localized: """
        The flies found an antivirus. It \
        was free.
        """)
    default:
      String(localized: """
        The windows are gone. The \
        antivirus is still installed. \
        This is as far as the computer \
        goes for now. More levels are \
        being installed.
        """)
    }
  }

  /// Whether the antivirus is opening
  /// windows: on 007, once installed.
  var plagued: Bool {
    level == 7 && infected
  }
}
