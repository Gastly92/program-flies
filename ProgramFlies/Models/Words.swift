extension Volume {
  /// Whether the antivirus is opening
  /// windows: on 007, once installed.
  var plagued: Bool {
    level == 7 && infected
  }
}
