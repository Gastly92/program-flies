import SwiftUI

struct WizardView: View {
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: "Setup", station: station
    ) {
      transfer
      if station.page == .setup {
        Text("Welcome to Program Flies")
          .font(.title2.bold())
        Text("""
          Install File Explorer to browse \
          this computer.
          """)
        Key(
          name: "Install",
          action: station.show(.installing)
        )
      } else if station.page == .installing {
        Text("Installing File Explorer…")
        meter
      } else {
        Text("File Explorer is ready.")
        Text("Finish to save changes.")
        Key(
          name: "Finish",
          action: station.finish
        )
      }
      Key(
        name: "Cancel", action: station.close
      )
    }
  }

  private var transfer: some View {
    HStack {
      Sprite(asset: "Disk", size: 40)
      GeometryReader { box in
        let phase = CGFloat(
          station.page == .ready
            ? 32 : station.step
        )
          / 32
        VStack(spacing: 0) {
          Sprite(asset: "Bug", size: 26)
          Sprite(asset: "Memo", size: 18)
        }
        .position(
          x: 13 + (box.size.width - 26)
            * phase,
          y: 30 - 8 * sin(phase * .pi)
        )
      }
      Sprite(asset: "Folder", size: 44)
    }
    .frame(height: 64)
    .padding(.horizontal, 10)
    .background(Chrome.title.gradient)
  }

  private var meter: some View {
    GeometryReader { box in
      Chrome.title
        .frame(
          width: box.size.width
            * CGFloat(station.step) / 32
        )
    }
    .frame(height: 18)
    .padding(3)
    .background(.white)
    .border(Chrome.ink)
  }
}
