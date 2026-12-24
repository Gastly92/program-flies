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
      Text("Taskbar Setup")
        .font(.title2.bold())
      Text("""
        Install the taskbar to keep \
        programs within reach.
        """)
      install(.fitting)
    case .bin:
      Text("Recycle Bin Setup")
        .font(.title2.bold())
      Text("""
        Install the Recycle Bin to keep \
        what you throw away.
        """)
      install(.binning)
    case .pad:
      Text("Notepad Setup")
        .font(.title2.bold())
      Text("""
        Install Notepad to change what \
        text files say.
        """)
      install(.typing)
    case .installing:
      Text("Installing File Explorer…")
      meter
      cancel
    case .fitting:
      Text("Installing the taskbar…")
      meter
      cancel
    case .binning:
      Text("Installing the Recycle Bin…")
      meter
      cancel
    case .typing:
      Text("Installing Notepad…")
      meter
      cancel
    case .ready:
      Text("File Explorer is ready.")
      finish
    case .fitted:
      Text("The taskbar is ready.")
      finish
    case .binned:
      Text("The Recycle Bin is ready.")
      finish
    default:
      Text("Notepad is ready.")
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

  /// Not on the last page: a slip there
  /// would mean installing again.
  private var cancel: some View {
    Key(
      name: "Cancel", action: station.close
    )
  }

  private var transfer: some View {
    let done = station.page.installed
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

  @ViewBuilder
  private func install(
    _ next: ScreenID
  ) -> some View {
    Key(
      name: "Install",
      action: station.show(next)
    )
    cancel
  }
}
