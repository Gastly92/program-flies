import SwiftUI

extension View {
  /// Lets text grow to as many lines as it
  /// needs instead of truncating, e.g. at
  /// large text sizes.
  func wrapsText() -> some View {
    fixedSize(
      horizontal: false, vertical: true
    )
  }

  /// The accessibility identifier UI tests
  /// find this view by. In a window behind
  /// another it is `behind` instead.
  func testID(_ id: String) -> some View {
    modifier(Named(id: id))
  }

  /// Marks a button with no identifier of
  /// its own while its window is behind.
  func dimmed() -> some View {
    modifier(Dimmed())
  }

  /// Takes the full width, with the content
  /// placed by `alignment`.
  func fullWidth(
    _ alignment: Alignment = .center
  ) -> some View {
    frame(
      maxWidth: .infinity,
      alignment: alignment
    )
  }
}

/// Names a view for UI tests. Hiding a
/// window behind from accessibility did
/// not keep UI tests from finding its
/// buttons, so two windows gave two
/// matches. They skip `behind`.
private struct Named: ViewModifier {
  let id: String
  @Environment(\.behind)
  private var behind

  func body(content: Content) -> some View {
    content.accessibilityIdentifier(
      behind ? "behind" : id
    )
  }
}

/// The same for a button without a name:
/// it gets one only while behind, so a
/// name given outside still holds.
private struct Dimmed: ViewModifier {
  @Environment(\.behind)
  private var behind

  func body(content: Content) -> some View {
    if behind {
      content
        .accessibilityIdentifier("behind")
    } else {
      content
    }
  }
}

private struct BehindKey: EnvironmentKey {
  static let defaultValue = false
}

extension EnvironmentValues {
  /// Whether the view is in a window
  /// behind another.
  var behind: Bool {
    get { self[BehindKey.self] }
    set { self[BehindKey.self] = newValue }
  }
}

private struct FoldableKey: EnvironmentKey {
  static let defaultValue = false
}

extension EnvironmentValues {
  /// Whether the view's window can be
  /// minimized: it has a taskbar button,
  /// and the taskbar is installed.
  var foldable: Bool {
    get { self[FoldableKey.self] }
    set { self[FoldableKey.self] = newValue }
  }
}
