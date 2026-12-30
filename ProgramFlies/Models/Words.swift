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

  /// Whether the antivirus has the robot
  /// in quarantine: on 009, until the
  /// player lets it out. There is fog,
  /// and every window's title is "Help".
  var captive: Bool {
    level == 9 && !rescued
  }

  /// Whether the antivirus has the
  /// taskbar's menu too: on 009, until
  /// the flies take it back.
  var seized: Bool {
    level == 9 && !helped
  }

  /// Whether the menu has Help: the flies
  /// add it on 009, and it stays.
  var guided: Bool {
    level > 8 && !seized
  }
}
