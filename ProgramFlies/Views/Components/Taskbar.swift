import SwiftUI

/// The bar along the bottom from 003 on:
/// a fly that opens a menu of what is
/// installed, and of an update when one
/// waits, a clock and, from 006 on, a
/// robot next to it. Between them, a
/// button for each open window.
struct Taskbar: View {
  /// Observed: the bar outlives each
  /// page, so it must redraw itself when
  /// the menu opens or closes.
  @ObservedObject var station: Station

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      if station.started {
        ViewThatFits(in: .horizontal) {
          programs.fixedSize()
          programs.fixedSize(
            horizontal: false,
            vertical: true
          )
        }
        .padding(.horizontal, 4)
      } else if let app = station.offered {
        Button(action: station.quit(app)) {
          Text("Close")
            .padding(.horizontal, 14)
            .frame(minHeight: 48)
            .raised()
        }
        .padding(.horizontal, 4)
        .testID("quit")
      } else if station.volume.staffed,
        station.notice == .balloon {
        Balloon(station: station)
      }
      bar
    }
  }

  private var programs: some View {
    let items = station.volume.programs
    return VStack(spacing: 0) {
      ForEach(items, id: \.self) { item in
        Button(
          action: station.launch(item)
        ) {
          entry(
            station.symbol(item),
            item == .notes
              ? Text("Notepad")
              : station.name(item)
          )
        }
        .testID("launch-\(item.rawValue)")
      }
      if station.volume.outdated {
        Chrome.ink
          .frame(height: 1)
        Button(action: station.update) {
          entry("Disk", Text("""
            Restart to install updates
            """))
        }
        .testID("update")
      }
    }
    .raised()
  }

  private func entry(
    _ icon: String, _ name: Text
  ) -> some View {
    HStack {
      Sprite(asset: icon, size: 30)
      name
        .wrapsText()
    }
    .padding(.horizontal, 12)
    .frame(minHeight: 48)
    .fullWidth(.leading)
    .contentShape(Rectangle())
  }

  private var bar: some View {
    HStack {
      Button(action: station.toggle) {
        Sprite(asset: "Bug", size: 30)
          .padding(7)
          .raised()
      }
      .accessibilityLabel(Text("Programs"))
      .testID("fly")
      Tabs(station: station)
      Spacer(minLength: 0)
      if station.volume.staffed {
        Tray(station: station)
      }
      clock
    }
    .padding(4)
    .background(Chrome.plate)
    .overlay(alignment: .top) {
      Color.white
        .frame(height: 2)
    }
  }

  private var clock: some View {
    TimelineView(.everyMinute) { tick in
      Text(
        station.time(tick.date),
        style: .time
      )
      .foregroundStyle(Chrome.ink)
      .padding(.horizontal, 10)
      .frame(minHeight: 44)
      .border(Chrome.ink)
      .testID("clock")
    }
  }
}
