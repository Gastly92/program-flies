import SwiftUI

/// The pages a window turns through, all
/// drawn unseen behind the one in view, so
/// the window is always as tall as the
/// tallest. Text is at the top of a page
/// and its buttons are at the foot.
struct Steady<Words: View, Keys: View>:
  View {
  let page: ScreenID
  @ViewBuilder
  let words: (ScreenID) -> Words
  @ViewBuilder
  let keys: (ScreenID) -> Keys

  var body: some View {
    ZStack {
      ForEach(page.course, id: \.self) {
        sheet($0)
      }
    }
    .hidden()
    .overlay {
      sheet(page)
    }
  }

  private func sheet(
    _ page: ScreenID
  ) -> some View {
    VStack(
      alignment: .leading, spacing: 16
    ) {
      // Ahead of the buttons' spare room,
      // or the last line is cut short.
      Group {
        words(page)
      }
      .wrapsText()
      VStack(spacing: 16) {
        keys(page)
      }
      .frame(
        maxHeight: .infinity,
        alignment: .bottom
      )
    }
    .fullWidth(.leading)
  }
}
