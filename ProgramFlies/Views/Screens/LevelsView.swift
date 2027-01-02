import SwiftUI

/// The levels reached, from the level's
/// badge, nine to a page: a tap goes to
/// one, back or forward. Each shows its
/// picture, a solved one a check, and
/// the one showing is marked. While a
/// level is played again the list says
/// so, and later ones are locked. Start
/// Over is at the foot, or Stop Replay.
struct LevelsView: View {
  /// Observed: turning a page changes no
  /// window.
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: Text("Levels"),
      station: station
    ) {
      if station.parked != nil {
        Text("""
          Replaying Level \(station.rerun).
          """)
      }
      pages
      if station.albums > 1 {
        pager
      }
      ViewThatFits(in: .horizontal) {
        HStack { keys }
        VStack { keys }
      }
    }
  }

  /// The page showing. A swipe or an arrow
  /// slides the other in: the first from
  /// the left, a later one from the right.
  /// Not a paging scroll view, which on
  /// 010 opened on the first page. The
  /// swipe comes before the buttons, so
  /// it never opens a level.
  private var pages: some View {
    ZStack {
      ForEach(
        0..<station.albums, id: \.self
      ) { album in
        if album == station.album {
          grid(album)
            .transition(
              .move(
                edge: album == 0
                  ? .leading : .trailing
              )
            )
        }
      }
    }
    .clipped()
    .highPriorityGesture(
      DragGesture(minimumDistance: 24)
        .onEnded(
          station.swipe(\.translation)
        )
    )
  }

  /// Three rows of three, also when fewer
  /// are reached, so the window keeps its
  /// size.
  private func grid(
    _ album: Int
  ) -> some View {
    VStack(spacing: 8) {
      ForEach(0..<3, id: \.self) { row in
        HStack(spacing: 8) {
          ForEach(1..<4, id: \.self) { nth in
            place(album * 9 + row * 3 + nth)
          }
        }
      }
    }
  }

  @ViewBuilder
  private func place(
    _ level: Int
  ) -> some View {
    let here = level == station.volume.spot
    if level > station.reached {
      Thumb(level: level, state: .unseen)
        .accessibilityHidden(true)
    } else {
      let state = kind(of: level)
      Button(
        action: station.visit(level)
      ) {
        Thumb(
          level: level,
          state: state,
          here: here
        )
      }
      .accessibilityLabel(
        Volume(level: level).title
      )
      .accessibilityValue(state.name)
      .accessibilityAddTraits(
        here ? .isSelected : []
      )
      .testID("level\(level)")
    }
  }

  private func kind(
    of level: Int
  ) -> Thumb.Kind {
    if station.locked(level) {
      return .locked
    }
    return station.solved(level)
      ? .solved : .open
  }

  private var pager: some View {
    let album = station.album
    let count = station.albums
    return HStack {
      arrow("<", album == 0, -1)
        .accessibilityLabel(
          Text("Previous page")
        )
        .testID("previous")
      Text("\(album + 1) of \(count)")
        .fullWidth()
      arrow(">", album == count - 1, 1)
        .accessibilityLabel(
          Text("Next page")
        )
        .testID("next")
    }
  }

  private func arrow(
    _ mark: String,
    _ off: Bool,
    _ step: Int
  ) -> some View {
    Button(action: station.flip(step)) {
      Text(verbatim: mark)
        .bold()
        .frame(width: 44, height: 44)
        .raised()
    }
    .disabled(off)
    .opacity(off ? 0.45 : 1)
  }

  @ViewBuilder
  private var keys: some View {
    if station.parked == nil {
      Key(
        name: "Start Over",
        action: station.show(.reset)
      )
    } else {
      Key(
        name: "Stop Replay",
        action: station.resume
      )
    }
    Key(
      name: "Cancel", action: station.back
    )
  }
}
