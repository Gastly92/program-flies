import SwiftUI

/// How the desktop's icons are laid out
/// above the open window. They never
/// scroll, so on a short phone or with
/// very large text they share one row.
enum Desk {
  static func cramped(
    height: CGFloat, large: Bool
  ) -> Bool {
    large || height < 700
  }

  static func layout(
    cramped: Bool
  ) -> AnyLayout {
    cramped
      ? AnyLayout(
        HStackLayout(
          alignment: .top, spacing: 18
        )
      )
      : AnyLayout(VStackLayout(spacing: 26))
  }
}
