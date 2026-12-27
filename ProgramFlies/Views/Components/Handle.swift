import SwiftUI

/// Something on the desktop the player
/// can open, or hold for its menu while
/// a ring fills around its picture.
/// VoiceOver gets both as actions.
struct Handle<Content: View>: View {
  let item: ScreenID
  /// Observed: the ring follows a hold,
  /// which changes no page.
  @ObservedObject var station: Station
  /// Where the picture sits, and its
  /// size: the ring goes around it.
  let spot: Alignment
  let size: CGFloat
  @ViewBuilder
  let content: Content

  var body: some View {
    let open = station.show(item)
    let menu = station.menu(item)
    let turn = station.ring(item)
    content
      .contentShape(Rectangle())
      .overlay(alignment: spot) {
        Circle()
          .trim(from: 0, to: turn)
          .stroke(Chrome.glow, lineWidth: 5)
          .rotationEffect(.degrees(-90))
          .frame(width: size, height: size)
          .animation(
            station.pace, value: turn
          )
          .allowsHitTesting(false)
      }
      .onTapGesture(
        count: item.taps, perform: open
      )
      .onLongPressGesture(
        minimumDuration: 0.8,
        perform: menu,
        onPressingChanged:
          station.press(item)
      )
      .accessibilityElement(
        children: .combine
      )
      .accessibilityLabel(
        station.name(item)
      )
      .accessibilityAddTraits(.isButton)
      .accessibilityAction(.default, open)
      .accessibilityAction(
        named: Text("Menu"), menu
      )
      .testID(item.rawValue)
  }
}

extension Station {
  /// A file's name. Names stay literal.
  /// Only the words around them are
  /// translated.
  func name(_ item: ScreenID) -> Text {
    guard let name = volume.name(of: item)
    else {
      switch item {
      case .trash:
        return Text("Recycle Bin")
      case .game:
        return Text("Fly Sweeper")
      default:
        return Text("File Explorer")
      }
    }
    return item.sealed
      ? Text("\(name) (read-only)")
      : Text(verbatim: name)
  }

  /// The same under a desktop icon. A
  /// long name may break after an
  /// underscore.
  func tag(_ item: ScreenID) -> Text {
    guard let name = volume.name(of: item)
    else {
      return self.name(item)
    }
    return Text(
      verbatim: name.replacingOccurrences(
        of: "_", with: "_\u{200B}"
      )
    )
  }

  /// The title of a file's window. Once
  /// Notepad is installed, text files
  /// open in it.
  func title(_ item: ScreenID) -> Text {
    if item == .notes,
      volume.notes == nil {
      return Text("Untitled - Notepad")
    }
    guard literate, item.prose,
      let file = volume.name(of: item)
    else {
      return name(item)
    }
    return Text("\(file) - Notepad")
  }

  /// The picture for `item`. The Recycle
  /// Bin shows when it holds something.
  func symbol(_ item: ScreenID) -> String {
    let thrown = volume.children(
      of: .trash
    )
    return item == .trash && !thrown.isEmpty
      ? "Stuffed" : item.symbol
  }
}

extension ScreenID {
  var symbol: String {
    switch self {
    case _ where prose:
      "Memo"
    case .picture, .dusk, .junk, .midnight,
      .sunrise, .frost, .leaves, .bloom:
      "Memo"
    case .setup, .package, .upgrade,
      .relic, .bin, .husk, .crate, .sweeper,
      .shell, .casing, .peel, .rind, .pith,
      .stub, .chip, .shard, .nub, .bit,
      .sliver:
      "Setup"
    case .taskbarExe:
      "Setup"
    case .notepadExe:
      "Memo"
    case .quack, .dud, .antivirusExe:
      "Shield"
    case .robot, .robotExe:
      "Robot"
    case _ where popup:
      "Shield"
    case .trash, .recycleExe:
      "Bin"
    case .drive:
      "Disk"
    case .pest, .gnat:
      "Bug"
    case .jar:
      "Jar"
    case .game, .sweeperExe:
      "Sweeper"
    default:
      "Folder"
    }
  }
}
