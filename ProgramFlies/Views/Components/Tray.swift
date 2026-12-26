import SwiftUI

/// The robot by the clock, with a red dot
/// while it wants something.
struct Tray: View {
  @ObservedObject var station: Station

  var body: some View {
    Button(action: station.show(.robot)) {
      Sprite(asset: "Robot", size: 34)
        .padding(5)
        .overlay(alignment: .topTrailing) {
          if station.notice != .quiet {
            Circle()
              .fill(Chrome.alarm)
              .stroke(.white, lineWidth: 2)
              .frame(width: 14, height: 14)
          }
        }
        .contentShape(Rectangle())
    }
    .accessibilityLabel(Text("Robot"))
    .testID("robot")
  }
}

/// What the robot says when a level
/// begins, over the bar and pointing at
/// it. A tap opens the robot.
struct Balloon: View {
  let station: Station

  var body: some View {
    Button(action: station.show(.robot)) {
      words
        .wrapsText()
        .foregroundStyle(Chrome.ink)
        .padding(14)
        .padding(.bottom, 12)
        .background {
          Bubble()
            .fill(Chrome.note)
            .stroke(Chrome.ink, lineWidth: 2)
        }
    }
    .fullWidth(.trailing)
    .padding(.horizontal, 12)
    .testID("balloon")
  }

  private var words: Text {
    station.volume.level == 6
      ? Text("Your attention is required.")
      : Text("FLIES. In MY computer.")
  }
}

/// A box with a tail at the bottom, over
/// the robot.
private struct Bubble: Shape {
  func path(in rect: CGRect) -> Path {
    let base = rect.maxY - 12
    let tail = max(
      rect.minX + 30, rect.maxX - 110
    )
    var path = Path()
    path.move(to: rect.origin)
    path.addLine(
      to: CGPoint(x: rect.maxX, y: rect.minY)
    )
    path.addLine(
      to: CGPoint(x: rect.maxX, y: base)
    )
    path.addLine(
      to: CGPoint(x: tail + 14, y: base)
    )
    path.addLine(
      to: CGPoint(x: tail, y: rect.maxY)
    )
    path.addLine(
      to: CGPoint(x: tail - 4, y: base)
    )
    path.addLine(
      to: CGPoint(x: rect.minX, y: base)
    )
    path.closeSubpath()
    return path
  }
}
