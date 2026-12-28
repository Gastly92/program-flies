extension Volume {
  /// Whether the antivirus is opening
  /// windows: on 007, once installed.
  var plagued: Bool {
    level == 7 && infected
  }

  /// Whether the clock shows no time: on
  /// 008, until the wizard sets it.
  var stopped: Bool {
    level == 8 && !timed
  }

  /// Whether a wizard lives in the clock:
  /// a click on it finds him.
  var haunted: Bool {
    level > 7
  }
}
