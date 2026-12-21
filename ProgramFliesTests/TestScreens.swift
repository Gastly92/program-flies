@testable import ProgramFlies
import SwiftUI

@MainActor
enum TestScreens {
  static func page(
    _ screen: ScreenID
  ) -> some View {
    ScreenHost(
      station: Station(preview: screen),
      screen: screen,
      jumpable: false
    )
    .transaction { $0.animation = nil }
  }
}
