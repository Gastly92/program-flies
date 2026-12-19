import SwiftUI

/// The bar along the bottom from 003 on:
/// a fly that opens the programs menu,
/// and a clock.
struct Taskbar: View {
  /// Observed: the bar outlives each
  /// page, so it must redraw itself when
  /// the menu opens or closes.
  @ObservedObject var station: Station

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      if station.page == .start {
        programs
      }
      bar
    }
  }

  private var programs: some View {
    Button(action: station.show(.root)) {
      HStack {
        Sprite(asset: "Folder", size: 30)
        Text("File Explorer")
      }
      .padding(.horizontal, 12)
      .frame(minHeight: 48)
      .raised()
    }
    .testID("launch")
    .padding(.leading, 4)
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
