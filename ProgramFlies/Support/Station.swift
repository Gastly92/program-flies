import Combine
import Foundation
import UIKit

@MainActor
final class Station: ObservableObject {
  private static let receipt =
    "desktop.explorer.v1"
  private static let taskbar =
    "desktop.taskbar.v1"
  private static let label =
    "desktop.programs.v1"
  /// The last minute of 1999, shown by
  /// the clock in previews and tests.
  private static let eve = Date(
    timeIntervalSince1970: 946_684_740
  )

  @Published private(set) var page: ScreenID
  @Published private(set) var step = 0
  /// Whether the taskbar's menu is open.
  @Published private(set) var started = false
  /// The name being typed in Rename.
  @Published var draft = Volume.original
  private(set) var volume: Volume
  /// The file or folder the menu is for.
  private(set) var item = ScreenID.programs
  /// Where the menu was opened.
  private var origin = ScreenID.root
  private let store: UserDefaults?
  private let frozen: Bool

  init(store: UserDefaults) {
    self.store = store
    frozen = false
    var level = 1
    if store.bool(forKey: Self.taskbar) {
      level = 3
    } else if store.bool(
      forKey: Self.receipt
    ) {
      level = 2
    }
    let disk = Volume(
      level: level,
      folder: store.string(
        forKey: Self.label
      ) ?? Volume.original
    )
    volume = disk
    page = disk.home
  }

  init(
    preview: ScreenID, frozen: Bool = true
  ) {
    store = nil
    self.frozen = frozen
    volume = Volume(showing: preview)
    let menu = preview == .start
    page = menu ? .third : preview
    started = menu
    step = 12
  }

  func close() {
    open(volume.home)
  }

  func open(_ target: ScreenID) {
    let next = volume.route(target)
    guard volume.contains(next) else {
      return
    }
    step = 0
    started = false
    page = next
  }

  func show(_ target: ScreenID)
    -> () -> Void {
    { self.open(target) }
  }

  /// Opens the context menu for `target`
  /// and remembers where to return.
  func menu(_ target: ScreenID)
    -> () -> Void {
    {
      self.item = target
      self.origin = self.page
      self.open(.menu)
    }
  }

  /// Leaves a menu or a dialog.
  func back() {
    open(volume.parent(of: page) ?? origin)
  }

  /// Opens or closes the taskbar's menu
  /// over whatever window is showing.
  func toggle() {
    started.toggle()
  }

  /// Rename, from the menu. Only the live
  /// programs folder can change its name.
  func edit() {
    guard item == .programs else {
      open(.denied)
      return
    }
    draft = volume.folder
    open(.rename)
  }

  /// Saves the typed name at once, so it
  /// survives a relaunch before the
  /// installer runs again.
  func rename() {
    let name = Volume.clean(draft)
    guard page == .rename, !name.isEmpty
    else { return }
    store?.set(name, forKey: Self.label)
    volume = Volume(
      level: volume.level, folder: name
    )
    open(origin)
  }

  func finish() {
    let key: String
    switch page {
    case .ready:
      key = Self.receipt
    case .fitted:
      key = Self.taskbar
    default:
      return
    }
    store?.set(true, forKey: key)
    volume = Volume(
      level: volume.level + 1,
      folder: volume.folder
    )
    open(page == .ready ? .swarm : .scatter)
  }

  /// The time the taskbar's clock shows.
  func time(_ now: Date) -> Date {
    store == nil ? Self.eve : now
  }

  /// ScreenHost cancels this task whenever
  /// the user leaves the current page.
  func animate(reduced: Bool) async {
    let start = page
    guard !frozen, let next = start.sequel
    else { return }
    if !reduced {
      for frame in 1...32 {
        try? await Task.sleep(
          for: .milliseconds(40)
        )
        guard !Task.isCancelled,
          page == start
        else { return }
        step = frame
      }
    }
    open(next)
    if next == volume.home {
      AccessibilityNotification
        .Announcement(volume.title).post()
    }
  }
}
