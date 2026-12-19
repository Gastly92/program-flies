import Combine
import Foundation
import UIKit

@MainActor
final class Station: ObservableObject {
  private static let receipt =
    "desktop.explorer.v1"

  @Published private(set) var page: ScreenID
  @Published private(set) var step = 0
  private(set) var volume: Volume
  private let store: UserDefaults?
  private let frozen: Bool

  init(store: UserDefaults) {
    self.store = store
    frozen = false
    let disk = Volume(
      installed: store.bool(
        forKey: Self.receipt
      )
    )
    volume = disk
    page = disk.home
  }

  init(
    preview: ScreenID, frozen: Bool = true
  ) {
    store = nil
    self.frozen = frozen
    volume = Volume(
      installed: Volume(installed: true)
        .contains(preview)
    )
    page = preview
    step = 12
  }

  func close() {
    open(volume.home)
  }

  func open(_ target: ScreenID) {
    guard volume.contains(target) else {
      return
    }
    step = 0
    page = target
  }

  func show(_ target: ScreenID)
    -> () -> Void {
    { self.open(target) }
  }

  func finish() {
    guard page == .ready else {
      return
    }
    store?.set(true, forKey: Self.receipt)
    volume = Volume(installed: true)
    open(.swarm)
  }

  /// ScreenHost cancels this task whenever
  /// the user leaves the current page.
  func animate(reduced: Bool) async {
    let start = page
    guard !frozen,
      start == .installing || start == .swarm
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
    if start == .installing {
      open(.ready)
    } else {
      open(.second)
      let label = String(
        localized: "Level 002"
      )
      AccessibilityNotification
        .Announcement(label).post()
    }
  }
}
