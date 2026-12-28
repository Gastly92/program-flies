import SwiftUI

/// The levels reached, from the level's
/// badge: a tap goes to one, back or
/// forward. A solved one has a star, and
/// the one in play is marked. Start Over
/// is at the foot.
struct LevelsView: View {
  let station: Station

  var body: some View {
    Panel(
      title: Text("Levels"),
      station: station
    ) {
      ForEach(
        1...station.reached, id: \.self
      ) { level in
        row(level)
      }
      Key(
        name: "Start Over",
        action: station.show(.reset)
      )
      Key(
        name: "Cancel", action: station.back
      )
    }
  }

  private func row(
    _ level: Int
  ) -> some View {
    let name = Volume(level: level).title
    let here = level == station.volume.level
    let done = station.solved(level)
    return Button(
      action: station.visit(level)
    ) {
      HStack {
        Text(name)
        Spacer()
        Image(systemName: "star.fill")
          .foregroundStyle(Chrome.glow)
          .padding(5)
          .background(Chrome.ink)
          .opacity(done ? 1 : 0)
          .accessibilityHidden(true)
      }
      .padding(.horizontal, 12)
      .frame(minHeight: 44)
      .foregroundStyle(
        here ? .white : Chrome.ink
      )
      .background(
        here ? Chrome.title : .white
      )
      .border(Chrome.ink)
    }
    .accessibilityValue(
      done
        ? Text("Solved")
        : Text(verbatim: "")
    )
    .accessibilityAddTraits(
      here ? .isSelected : []
    )
    .testID("level\(level)")
  }
}
