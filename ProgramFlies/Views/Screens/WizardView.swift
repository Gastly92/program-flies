import SwiftUI

struct WizardView: View {
  let page: ScreenID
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
    switch page {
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
    case .sweeper:
      Text("Fly Sweeper Setup")
        .font(.title2.bold())
      Text("""
        Install Fly Sweeper to find \
        flies hiding on this disk.
        """)
      install(.loading)
    case .quack:
      Text("TotallySafe Antivirus Setup")
        .font(.title2.bold())
      Text("""
        Install TotallySafe Antivirus. \
        It is totally safe. Totally. Do \
        not ask anyone.
        """)
      install(.dosing)
    case .easel:
      Text("Paint Setup")
        .font(.title2.bold())
      Text("""
        Install Paint to make pictures \
        of your own.
        """)
      install(.priming)
    case .snooze:
      Text("Screen Saver Setup")
        .font(.title2.bold())
      Text("""
        Install the screen saver for when \
        nobody is looking.
        """)
      install(.dozing)
    case .dozing:
      Text("Installing the screen saver…")
      meter
      cancel
    case .dozed:
      Text("The screen saver is ready.")
      finish
    case .priming:
      Text("Installing Paint…")
      meter
      cancel
    case .primed:
      Text("Paint is ready.")
      finish
    case .dosing:
      Text("Installing something…")
      meter
      cancel
    case .dosed:
      Text("Too late. It is ready.")
      finish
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
    case .loading:
      Text("Installing Fly Sweeper…")
      meter
      cancel
    case .wiring:
      Text("Activating the robot…")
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
    case .wired:
      Text("The robot is ready.")
      finish
    default:
      Text("Fly Sweeper is ready.")
      finish
    }
  }

  /// The bar stays, full, so the window
  /// keeps its height when Setup is
  /// done.
  @ViewBuilder
  private var finish: some View {
    Meter(step: 32)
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
    let done = page.installed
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
    Meter(step: station.step)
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
