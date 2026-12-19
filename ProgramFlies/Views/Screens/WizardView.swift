import SwiftUI

struct WizardView: View {
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: Text("Setup"),
      station: station
    ) {
      transfer
      steps
      Key(
        name: "Cancel", action: station.close
      )
    }
  }

  @ViewBuilder
  private var steps: some View {
    switch station.page {
    case .setup:
      Text("Welcome to Program Flies")
        .font(.title2.bold())
      Text("""
        Install File Explorer to browse \
        this computer.
        """)
      install(.installing)
    case .upgrade:
      Text("Welcome to Program Flies")
        .font(.title2.bold())
      Text("""
        Install the taskbar to keep \
        programs within reach.
        """)
      install(.fitting)
    case .installing:
      Text("Installing File Explorer…")
      meter
    case .fitting:
      Text("Installing the taskbar…")
      meter
    case .ready:
      Text("File Explorer is ready.")
      finish
    default:
      Text("The taskbar is ready.")
      finish
    }
  }

  @ViewBuilder
  private var finish: some View {
    Text("Finish to save changes.")
    Key(
      name: "Finish", action: station.finish
    )
  }

  private var transfer: some View {
    let page = station.page
    let done = page == .ready
      || page == .fitted
    return HStack {
      Sprite(asset: "Disk", size: 40)
      GeometryReader { box in
        let phase = CGFloat(
          done ? 32 : station.step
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

  private func install(
    _ next: ScreenID
  ) -> some View {
    Key(
      name: "Install",
      action: station.show(next)
    )
  }
}
