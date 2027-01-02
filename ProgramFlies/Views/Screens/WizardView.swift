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

  /// Setup keeps the height of its first
  /// page, unseen under the later ones, so
  /// the window never shrinks. The robot's
  /// has no first page: its two are alike.
  @ViewBuilder
  private var steps: some View {
    let first = page.opener
    if page == first {
      welcome(page)
    } else if let first {
      welcome(first)
        .hidden()
        .overlay { progress }
    } else {
      progress
    }
  }

  private func welcome(
    _ page: ScreenID
  ) -> some View {
    VStack(
      alignment: .leading, spacing: 16
    ) {
      name(page)
        .font(.title2.bold())
      pitch(page)
      Key(
        name: "Install",
        action: station.show(next(page))
      )
      cancel
    }
    .fullWidth(.leading)
  }

  private func name(
    _ page: ScreenID
  ) -> Text {
    switch page {
    case .setup:
      Text("Welcome to Program Flies")
    case .upgrade:
      Text("Taskbar Setup")
    case .bin:
      Text("Recycle Bin Setup")
    case .sweeper:
      Text("Fly Sweeper Setup")
    case .quack:
      Text("TotallySafe Antivirus Setup")
    case .easel:
      Text("Paint Setup")
    case .gift:
      Text("Solitaire Setup")
    default:
      Text("Screen Saver Setup")
    }
  }

  private func pitch(
    _ page: ScreenID
  ) -> Text {
    switch page {
    case .setup:
      Text("""
        Install File Explorer to browse \
        this computer.
        """)
    case .upgrade:
      Text("""
        Install the taskbar to keep \
        programs within reach.
        """)
    case .bin:
      Text("""
        Install the Recycle Bin to keep \
        what you throw away.
        """)
    case .sweeper:
      Text("""
        Install Fly Sweeper to find \
        flies hiding on this disk.
        """)
    case .quack:
      Text("""
        Install TotallySafe Antivirus. \
        It is totally safe. Totally. Do \
        not ask anyone.
        """)
    case .easel:
      Text("""
        Install Paint to make pictures \
        of your own.
        """)
    case .gift:
      Text("""
        Install Solitaire. It is a \
        present. Nobody signed the card.
        """)
    default:
      Text("""
        Install the screen saver for when \
        nobody is looking.
        """)
    }
  }

  private func next(
    _ page: ScreenID
  ) -> ScreenID {
    switch page {
    case .setup:
      .installing
    case .upgrade:
      .fitting
    case .bin:
      .binning
    case .sweeper:
      .loading
    case .quack:
      .dosing
    case .easel:
      .priming
    case .gift:
      .dealing
    default:
      .dozing
    }
  }

  /// The bar fills, and stays full when
  /// Setup is done. The button is at the
  /// foot, where Cancel was.
  private var progress: some View {
    let done = page.installed
    return VStack(
      alignment: .leading, spacing: 16
    ) {
      status
      Meter(step: done ? 32 : station.step)
      Group {
        if done {
          Key(
            name: "Finish",
            action: station.finish
          )
        } else {
          cancel
        }
      }
      .frame(
        maxHeight: .infinity,
        alignment: .bottom
      )
    }
    .fullWidth(.leading)
  }

  private var status: Text {
    switch page {
    case .dealing:
      Text("Installing Solitaire…")
    case .dealt:
      Text("Solitaire is ready.")
    case .dozing:
      Text("Installing the screen saver…")
    case .dozed:
      Text("The screen saver is ready.")
    case .priming:
      Text("Installing Paint…")
    case .primed:
      Text("Paint is ready.")
    case .dosing:
      Text("Installing something…")
    case .dosed:
      Text("Too late. It is ready.")
    case .installing:
      Text("Installing File Explorer…")
    case .fitting:
      Text("Installing the taskbar…")
    case .binning:
      Text("Installing the Recycle Bin…")
    case .loading:
      Text("Installing Fly Sweeper…")
    case .wiring:
      Text("Activating the robot…")
    case .ready:
      Text("File Explorer is ready.")
    case .fitted:
      Text("The taskbar is ready.")
    case .binned:
      Text("The Recycle Bin is ready.")
    case .wired:
      Text("The robot is ready.")
    default:
      Text("Fly Sweeper is ready.")
    }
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
}
