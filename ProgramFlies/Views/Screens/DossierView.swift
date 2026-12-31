import SwiftUI

/// The robot's Properties, while it is in
/// quarantine. Its boxes tick themselves
/// back, but for the one that matters,
/// which waits for OK.
struct DossierView: View {
  /// Observed: a tapped box changes no
  /// page.
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: Text("Properties"),
      station: station
    ) {
      HStack {
        Sprite(asset: "Robot", size: 30)
        station.name(.robotExe)
      }
      Text("Type: Assistant, unappreciated")
      Text("Mood: Not in the manual")
      Text("Flies counted: All of them")
      Text("Last thanked: Never")
      boxes
      if let quip = station.quip {
        Text(quip)
          .padding(12)
          .fullWidth(.leading)
          .background(Chrome.note)
          .testID("quip")
      }
      Key(
        name: "OK", action: station.release
      )
    }
  }

  private var boxes: some View {
    VStack(alignment: .leading, spacing: 0) {
      Box(
        name: "Always right",
        ticked: true,
        action: station.poke(0)
      )
      Box(
        name: "Sense of humor",
        ticked: false,
        action: station.poke(1)
      )
      Box(
        name: "Likes flies",
        ticked: false,
        action: station.poke(2)
      )
      Box(
        name: "Quarantined",
        ticked: !station.pardoned,
        action: station.pardon
      )
    }
  }
}
