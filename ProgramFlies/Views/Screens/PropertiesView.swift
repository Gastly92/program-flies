import SwiftUI

/// A file's or folder's properties. The
/// name is a field where it can change.
struct PropertiesView: View {
  private static let percent =
    FloatingPointFormatStyle<Double>
    .Percent()
    .precision(.fractionLength(0...1))

  @ObservedObject var station: Station
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  var body: some View {
    let item = station.item
    let disk = station.volume
    let icon = station.symbol(item)
    let share = disk.share(of: item)
    let part = share.formatted(Self.percent)
    let still = station.frozen || reduced
    Panel(
      title: Text("Properties"),
      station: station
    ) {
      HStack {
        Sprite(asset: icon, size: 30)
        if station.locked {
          station.name(item)
        } else {
          field
        }
      }
      facts
      HStack(spacing: 12) {
        Pie(share: share, still: still)
        Text("\(part) of disk")
      }
      Key(name: "OK", action: station.rename)
      Key(
        name: "Cancel", action: station.back
      )
    }
  }

  /// Its kind, where a fly is from, and
  /// its size.
  @ViewBuilder
  private var facts: some View {
    let item = station.item
    let disk = station.volume
    let size = disk.size(of: item)
    let free = disk.free
    Text("Type: \(item.kind)")
    if let source = item.source {
      Text("From: \(source)")
    }
    if item == .drive {
      let whole = Volume.capacity
      Text("""
        Capacity: \
        \(whole, format: .number) bytes
        """)
      Text("""
        Used: \(size, format: .number) \
        bytes
        """)
      Text("""
        Free: \(free, format: .number) \
        bytes
        """)
    } else {
      Text("""
        Size: \(size, format: .number) \
        bytes
        """)
    }
    if station.shut {
      Text("Read-only")
    }
  }

  private var field: some View {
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
  }
}
