import SwiftUI

/// The bar along the bottom from 003 on:
/// a fly that opens a menu of what is
/// installed, and of an update when one
/// waits, a clock and, from 006 on, a
/// robot in the clock's box. From 008
/// on the clock is a button. On 009 a
/// virus sits where the fly does. Between
/// them, a button for each open window,
/// which offers what to do with it.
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
        offer(app)
          .fixedSize()
          .padding(.horizontal, 4)
      } else if station.volume.staffed,
        station.notice == .balloon {
        Balloon(station: station)
      }
      bar
    }
  }

  /// The menu, or the group of games in
  /// its place, under a line that leads
  /// back.
  private var programs: some View {
    let open = station.grouped
    let items = open
      ? Volume.games
      : station.volume.programs
    return VStack(spacing: 0) {
      if open {
        back
      }
      ForEach(items, id: \.self) {
        line($0)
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

  /// The line that leads back from the
  /// group of games.
  @ViewBuilder
  private var back: some View {
    Button(action: station.group(false)) {
      entry("Folder", Text("Games"), "◀")
    }
    .accessibilityLabel(Text("Back"))
    .testID("group-back")
    Chrome.ink
      .frame(height: 1)
  }

  /// A program, or a group of them.
  private func line(
    _ item: ScreenID
  ) -> some View {
    let name = item == .notes
      ? Text("Notepad") : station.name(item)
    return Button(
      action: station.start(item)
    ) {
      entry(
        station.symbol(item),
        name,
        item == .games ? "▶" : nil
      )
    }
    .accessibilityLabel(name)
    .testID("launch-\(item.rawValue)")
  }

  /// What a tap on a taskbar button
  /// offers for its window.
  private func offer(
    _ app: ScreenID
  ) -> some View {
    let icon = station.symbol(app)
    return VStack(spacing: 0) {
      if let lift = station.lift(app) {
        Button(action: station.focus(app)) {
          entry(icon, Text(lift))
        }
        .testID("lift")
      }
      if !station.folded(app) {
        Button(action: station.fold(app)) {
          entry(icon, Text("Minimize"))
        }
        .testID("fold")
      }
      Button(action: station.shut(app)) {
        entry(icon, Text("Close"))
      }
      .testID("quit")
    }
    .raised()
  }

  /// A line of a menu: a picture, a
  /// name and, for a group, which way it
  /// leads.
  private func entry(
    _ icon: String,
    _ name: Text,
    _ way: String? = nil
  ) -> some View {
    HStack {
      Sprite(asset: icon, size: 30)
      name
        .wrapsText()
      if let way {
        Spacer(minLength: 12)
        Text(verbatim: way)
      }
    }
    .padding(.horizontal, 12)
    .frame(minHeight: 48)
    .fullWidth(.leading)
    .contentShape(Rectangle())
  }

  private var bar: some View {
    let ill = station.seized
    return HStack {
      Button(action: station.toggle) {
        Sprite(
          asset: ill ? "Virus" : "Bug",
          size: 30
        )
        .padding(7)
        .raised()
      }
      .accessibilityLabel(
        ill ? Text("Virus")
          : Text("Programs")
      )
      .testID("fly")
      Tabs(station: station)
      Spacer(minLength: 0)
      HStack(spacing: 0) {
        if station.volume.staffed {
          Tray(station: station)
        }
        clock
      }
      .frame(minHeight: 48)
      .border(Chrome.ink)
    }
    .padding(4)
    .background(Chrome.plate)
    .overlay(alignment: .top) {
      Color.white
        .frame(height: 2)
    }
  }

  /// The clock. From 008 on a wizard
  /// lives in it, and a tap finds him.
  private var clock: some View {
    TimelineView(.everyMinute) { tick in
      if station.volume.haunted {
        Button(
          action: station.launch(.mage)
        ) {
          face(tick.date)
            .frame(minHeight: 44)
            .contentShape(Rectangle())
        }
        .testID("clock")
      } else {
        face(tick.date)
          .testID("clock")
      }
    }
  }

  /// The time, or none while the clock
  /// is not set. An unseen wide time keeps
  /// the clock one width, so the robot
  /// beside it never moves.
  private func face(
    _ now: Date
  ) -> some View {
    ZStack {
      Text(Station.wide(now), style: .time)
        .hidden()
      if station.volume.stopped {
        Text(verbatim: Volume.blank)
          .accessibilityLabel(
            Text("Clock, not set")
          )
      } else {
        Text(
          station.time(now), style: .time
        )
      }
    }
    .foregroundStyle(Chrome.ink)
    .padding(.horizontal, 10)
  }
}
