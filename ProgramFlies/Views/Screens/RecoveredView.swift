import SwiftUI

struct RecoveredView: View {
  let station: Station

  var body: some View {
    Panel(
      title: "Signal recovered",
      station: station
    ) {
      Text("Shift 01 complete")
        .font(.title2.bold())
        .testID("solved")
      Text("Transcript")
        .bold()
      Text("""
        “Jo? Leave the light on. \
        I can see the coast now.”
        """)
      Divider()
      Text("""
        End of the first shift. Your \
        progress is saved on this device.
        """)
    }
  }
}
