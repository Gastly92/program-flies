@testable import ProgramFlies
import XCTest

@MainActor
final class AppLaunchTests: XCTestCase {
  func testProgressAcrossLaunches() throws {
    let name = UUID().uuidString
    let store = try XCTUnwrap(
      UserDefaults(suiteName: name)
    )
    defer {
      store.removePersistentDomain(
        forName: name
      )
    }
    func launch() -> Station {
      AppLaunch(
        arguments: ["-showScreen", "log"],
        defaults: store
      ).station
    }
    let first = launch()
    XCTAssertEqual(first.page, .desktop)
    let code = first.archive.answer
    first.show(.terminal)()
    first.input = "000"
    first.submit()
    XCTAssertEqual(first.page, .rejected)
    XCTAssertTrue(first.input.isEmpty)
    let next = launch()
    XCTAssertEqual(next.page, .desktop)
    XCTAssertEqual(next.archive.answer, code)
    XCTAssertEqual(
      next.archive.tapes.map(\.time),
      first.archive.tapes.map(\.time)
    )
    next.input = code
    next.submit()
    XCTAssertEqual(next.page, .recovered)
    XCTAssertEqual(launch().page, .recovered)
    XCTAssertEqual(
      launch().archive.answer, code
    )
  }

  func testPreviewIgnoresSave() {
    let launch = AppLaunch(
      arguments: [
        "-uiTesting", "-showScreen", "log",
      ],
      defaults: .standard
    )
    XCTAssertTrue(launch.isUITesting)
    XCTAssertEqual(launch.station.page, .log)
  }
}
