import SwiftUI
import UIKit

@main
struct ProgramFliesApp: App {
  private let launch: AppLaunch

  init() {
    let info = ProcessInfo.processInfo
    launch = AppLaunch(
      arguments: info.arguments,
      defaults: .standard
    )
    if launch.isUITesting {
      UIView.setAnimationsEnabled(false)
    }
  }

  var body: some Scene {
    WindowGroup {
      ScreenHost(
        station: launch.station,
        screen: launch.screen,
        jumpable: launch.jumpable
      )
    }
  }
}
