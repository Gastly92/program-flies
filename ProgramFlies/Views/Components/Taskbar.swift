import SwiftUI

/// The bar along the bottom from 003 on:
/// a fly that opens a menu of what is
/// installed, and a clock.
struct Taskbar: View {
  /// Observed: the bar outlives each
  /// page, so it must redraw itself when
  /// the menu opens or closes.
  @ObservedObject var station: Station

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      if station.started {
        programs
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
            item == .finale
              ? Text("Notepad")
              : station.name(item)
          )
        }
        .testID("launch-\(item.rawValue)")
      }
    }
    .fixedSize()
    .raised()
    .padding(.leading, 4)
  }

  private func entry(
    _ icon: String, _ name: Text
  ) -> some View {
    HStack {
      Sprite(asset: icon, size: 30)
      name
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
      Spacer()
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
