import Foundation

/// What Properties shows about a file or
/// folder, besides its name.
extension Volume {
  /// How many bytes the made-up disk
  /// holds.
  static let capacity = 4_194_304

  /// How much of the disk a file or
  /// folder takes, from 0 to 1.
  func share(of item: ScreenID) -> Double {
    Double(size(of: item))
      / Double(Self.capacity)
  }

  /// A size in bytes: made up, but the
  /// same every time. A folder weighs
  /// what it holds. File Explorer on the
  /// desktop is only a shortcut.
  func size(of item: ScreenID) -> Int {
    let inside = item == .root
      ? [] : children(of: item)
    guard inside.isEmpty else {
      return inside.reduce(0) {
        $0 + size(of: $1)
      }
    }
    switch item {
    case .picture, .dusk:
      return 921_654
    case .setup, .package:
      return 1_213_952
    case .upgrade, .relic:
      return 368_640
    case .solution, .outcome:
      return 148
    case .memo, .copy:
      return 64
    case .closing:
      return 78
    case .root:
      return 512
    case .pest:
      return 6
    default:
      return 38
    }
  }
}

extension ScreenID {
  /// The kind of file, as Properties
  /// names it.
  var kind: String {
    switch self {
    case .note, .memo, .closing, .original,
      .copy, .solution, .outcome:
      String(localized: "Text Document")
    case .picture, .dusk:
      String(localized: "Bitmap Image")
    case .setup, .package, .upgrade,
      .relic, .pest:
      String(localized: "Application")
    case .root:
      String(localized: "Shortcut")
    case .jar:
      String(localized: "Jar")
    default:
      String(localized: "File Folder")
    }
  }
}
