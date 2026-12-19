import SwiftUI

struct RenameView: View {
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: Text("Rename"),
      station: station
    ) {
      TextField("Name", text: $station.draft)
        .autocorrectionDisabled()
        .submitLabel(.done)
        .onSubmit(station.rename)
        .foregroundStyle(Chrome.ink)
        .tint(Chrome.title)
        .padding(10)
        .frame(minHeight: 44)
        .background(.white)
        .border(Chrome.ink)
        .testID("name")
      Key(name: "OK", action: station.rename)
      Key(
        name: "Cancel", action: station.back
      )
    }
  }
}
