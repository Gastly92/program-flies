@testable import ProgramFlies
import XCTest

final class ArchiveTests: XCTestCase {
  func testEvidenceMatchesOnlyLateTape()
    throws {
    for seed in [1, 2, 3, 42_136, 96_000] {
      let archive = Archive(seed: seed)
      let tapes = archive.tapes
      let late = tapes.filter {
        $0.time > "23:17"
      }
      XCTAssertEqual(late.count, 1)
      let voice = try XCTUnwrap(late.first)
      XCTAssertEqual(voice.relay.count, 3)
      let answer = " \(voice.relay)\n"
      XCTAssertEqual(
        archive.response(to: answer),
        .recovered
      )
      for tape in tapes
      where tape.file != voice.file {
        XCTAssertEqual(
          archive.response(to: tape.relay),
          .rejected
        )
      }
    }
  }

  func testStableVariants() {
    let sample = Archive(seed: 42_136)
    let again = Archive(seed: 42_136)
    let other = Archive(seed: 42_137)
    XCTAssertEqual(
      sample.tapes.map(\.time),
      again.tapes.map(\.time)
    )
    XCTAssertEqual(sample.answer, "768")
    XCTAssertEqual(
      other.response(to: sample.answer),
      .rejected
    )
    XCTAssertEqual(
      sample.response(to: " LoG\n"), .log
    )
    let invalid = ["", "0768", "log /", "ls"]
    for input in invalid {
      XCTAssertEqual(
        sample.response(to: input), .rejected
      )
    }
  }
}
