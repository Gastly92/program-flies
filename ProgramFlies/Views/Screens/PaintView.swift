import SwiftUI

/// Paint: a page of squares to color
/// with a finger, in three inks, and an
/// eraser.
struct PaintView: View {
  /// Observed: painting changes no page.
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: Text("Untitled - Paint"),
      station: station
    ) {
      ViewThatFits(in: .horizontal) {
        HStack { inks }
        VStack(alignment: .leading) { inks }
      }
      canvas
      Key(
        name: "Clear", action: station.blank
      )
    }
  }

  @ViewBuilder
  private var inks: some View {
    let ink = station.sketch.ink
    Switch(
      name: "Black",
      live: ink == 1,
      action: station.dip(1)
    )
    Switch(
      name: "Red",
      live: ink == 2,
      action: station.dip(2)
    )
    Switch(
      name: "Blue",
      live: ink == 3,
      action: station.dip(3)
    )
    Switch(
      name: "Eraser",
      live: ink == 0,
      action: station.dip(0)
    )
  }

  /// The page. A finger paints the
  /// squares it passes over.
  private var canvas: some View {
    let side = Sketch.side
    let grain = Sketch.grain
    let sketch = station.sketch
    return VStack(spacing: 0) {
      ForEach(0..<side, id: \.self) { row in
        HStack(spacing: 0) {
          ForEach(0..<side, id: \.self) {
            Chrome.inks[
              sketch.dots[row * side + $0]
            ]
            .frame(
              width: grain, height: grain
            )
          }
        }
      }
    }
    .border(Chrome.ink)
    .gesture(
      DragGesture(minimumDistance: 0)
        .onChanged(
          station.daub(\.location)
        )
    )
    .accessibilityElement()
    .accessibilityLabel(Text("Page"))
    .accessibilityValue(
      Text("Painted: \(sketch.count)")
    )
    .testID("page")
  }
}
