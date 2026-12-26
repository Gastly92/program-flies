import UIKit

/// The iPhone's own clipboard, for the
/// product key.
@MainActor
enum Clipboard {
  static func fill() {
    UIPasteboard.general.string = Volume.key
  }
}
