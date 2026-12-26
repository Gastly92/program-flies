import SwiftUI

/// An open window where it sits: over the
/// icons, under the level (an unseen copy
/// of the badge keeps that room at any
/// text size), following its title bar
/// anywhere it still fits. Only the one
/// in front answers; a tap on another
/// brings it forward. One behind is a
/// single hidden element: hiding alone
/// left its buttons for UI tests to find
/// twice.
struct Sheet: View {
  let pane: Pane
  /// Observed: which window is in front
  /// changes without this one changing.
  @ObservedObject var station: Station

  var body: some View {
    let page = pane.page
    let behind = pane.app != station.front
    VStack(spacing: 6) {
      LevelBadge(
        level: station.volume.level
      )
      .hidden()
      Inside(page: page, station: station)
        .environment(\.behind, behind)
        .overlay {
          if behind {
            cover
          }
        }
        .accessibilityElement(
          children: behind
            ? .ignore : .contain
        )
        .accessibilityHidden(behind)
        .overlay(alignment: .top) {
          if page.carried {
            flies
          }
        }
        .padding(.leading, 18)
    }
    .frame(maxWidth: page.popup ? 290 : nil)
    .padding([.top, .leading], 18)
    .padding([.trailing, .bottom], 14)
    .onGeometryChange(
      for: CGSize.self,
      of: \.size,
      action: station.frame(pane.app)
    )
    .offset(station.place(pane))
    .id(page)
  }

  private var cover: some View {
    Button(
      action: station.focus(pane.app)
    ) {
      Color.clear
        .contentShape(Rectangle())
    }
  }

  /// The flies that carry a pop-up off.
  private var flies: some View {
    HStack {
      Sprite(asset: "Bug", size: 34)
      Spacer()
      Sprite(asset: "Bug", size: 34)
    }
    .offset(y: -22)
  }
}
