import Combine
import SwiftUI

@MainActor
final class Station: ObservableObject {
  /// The last minute of 1999, shown by
  /// the clock in previews and tests.
  private static let eve = Date(
    timeIntervalSince1970: 946_684_740
  )

  /// The page of the window in front, or
  /// the desktop when none is open.
  @Published var page: ScreenID
  /// The open windows, back to front.
  @Published var panes: [Pane] = []
  @Published var step = 0
  /// Whether the taskbar's menu is open.
  @Published var started = false
  /// What the player is holding down.
  @Published var held: ScreenID?
  /// Which desktop icon the fly is on.
  @Published var perch = 1
  /// The taskbar button that was tapped,
  /// which offers Minimize and Close.
  @Published var offered: ScreenID?
  /// Which set of taskbar buttons shows.
  @Published var shelf = 0
  /// The name being typed in Properties.
  @Published var draft = Volume.original
  /// Closing its window keeps the board,
  /// a relaunch deals another.
  @Published var sweeper: Sweeper
  /// Solitaire's game. It is saved as it
  /// goes, and a relaunch finds it.
  @Published var cards: Solitaire
  /// Whether the taskbar's menu shows
  /// its group of games.
  @Published var grouped = false
  /// What is typed in Notepad, a file.
  @Published var texts: [
    ScreenID: String
  ] = [:]
  /// The product key being typed.
  @Published var code = ""
  /// How the robot asks for attention.
  @Published var notice = Notice.balloon
  /// How often a pop-up's loud buttons
  /// were tried.
  @Published var bids = 0
  /// Paint's page. Closing its window
  /// keeps it, a relaunch starts a new
  /// one.
  @Published var sketch = Sketch()
  /// The box last tapped in the robot's
  /// Properties, which ticked itself
  /// back.
  @Published var poked: Int?
  /// Whether Quarantined is unticked
  /// there, waiting for OK.
  @Published var pardoned = false
  /// Which page of nine the list of
  /// levels shows, from 0.
  @Published var album = 0
  /// The clock of a level change: what is
  /// drawn moves it, and its end is the
  /// level's start.
  var timer = Pace()
  /// Whether the keyboard is up. The
  /// taskbar makes room for it.
  @Published var keyed = false
  /// Whether the screen saver shows.
  @Published var asleep = false
  /// How many seconds nothing has been
  /// touched.
  var lull = 0
  /// The disk of the level in play.
  /// Changed only where it is saved too.
  var volume: Volume
  /// The game itself, set aside while an
  /// earlier level is played again.
  var parked: Volume?
  /// The later level asked for while one
  /// is played again.
  var bound = 1
  /// The level whose desktop the flies
  /// carry off.
  var left: Int?
  /// The file or folder the menu is for.
  var item = ScreenID.programs
  /// Where the menu was opened.
  var origin = ScreenID.root
  /// The desktop under the windows, or
  /// what a level change shows instead.
  var scene: ScreenID
  /// How much room windows have.
  var room = CGSize.zero
  /// How many windows have opened.
  var born = 0
  let ledger: Ledger
  /// Previews and tests hold still.
  let frozen: Bool

  init(
    store: UserDefaults,
    seed: UInt64 = .random(in: 0...(.max))
  ) {
    sweeper = Sweeper(seed: seed)
    let book = Ledger(store: store)
    ledger = book
    cards = book.hand
      ?? Solitaire(deal: Int(seed % 1000))
    frozen = false
    let disk = Ledger.load(store)
    let spot = store.integer(
      forKey: Ledger.spot
    )
    let again = (1..<disk.level)
      .contains(spot)
    var game = again
      ? disk.past(spot) : disk
    let desk = store.integer(
      forKey: Ledger.desk
    )
    if (1..<game.level).contains(desk) {
      game.away = desk
    }
    volume = game
    parked = again ? disk : nil
    page = volume.home
    scene = volume.home
    settle()
  }

  init(
    preview: ScreenID, frozen: Bool = true
  ) {
    ledger = Ledger(store: nil)
    sweeper = Sweeper(seed: 7)
    cards = Solitaire(deal: 0)
    self.frozen = frozen
    volume = Volume(showing: preview)
    page = preview
    scene = volume.home
    stage(preview)
    if edits(page) {
      text = volume.written
    }
    started = [
      .start, .tools, .suite, .studio,
      .roster, .lineup, .games,
    ]
    .contains(preview)
    step = 12
    heed(page)
  }

  /// Close, on a window's title bar. One
  /// pop-up asks first.
  func close() {
    if page == .doubt {
      open(.surely)
    } else if let app = front {
      leave(app)
    }
  }

  /// Opening the fly only shoos it to
  /// the next icon. In the jar a fly
  /// stays put, and shows its Properties.
  /// Notepad keeps what is typed in a
  /// file until its window closes.
  func open(_ target: ScreenID) {
    if target == .gnat || target == .moth {
      pick(target)
      edit()
      return
    }
    guard target != .pest else {
      if page == .jar {
        pick(.pest)
        edit()
        return
      }
      perch += 1
      dismiss()
      return
    }
    let next = volume.route(target)
    guard volume.contains(next) else {
      return
    }
    step = 0
    started = false
    grouped = false
    offered = nil
    guard next != .saver else {
      asleep = true
      return
    }
    if next.app == .menu {
      mark()
    }
    place(next)
    if edits(next), texts[next] == nil {
      texts[next] = volume.written
    }
    heed(next)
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
      self.pick(target)
      self.open(.menu)
    }
  }

  /// Properties, in File Explorer, for
  /// the folder that is open.
  func inspect(_ target: ScreenID)
    -> () -> Void {
    {
      self.pick(target)
      self.edit()
    }
  }

  /// Delete, on a file's own toolbar.
  func discard(_ target: ScreenID)
    -> () -> Void {
    {
      self.pick(target)
      self.delete()
    }
  }

  /// What a menu or Properties is for, and
  /// where it began.
  func pick(_ target: ScreenID) {
    held = nil
    item = target
    mark()
  }

  /// Remembers the page a dialog opens
  /// over, to go back to. One opened from
  /// another keeps the first one's.
  private func mark() {
    if page.app != .menu {
      origin = page
    }
  }

  /// A tap beside an open menu shuts it.
  func dismiss() {
    guard page == .menu else {
      return
    }
    back()
  }

  /// Tracks a finger held on `target`,
  /// so its ring can fill.
  func press(_ target: ScreenID)
    -> (Bool) -> Void {
    { self.held = $0 ? target : nil }
  }

  /// A tap on the level's badge lists
  /// the levels reached, to go to. With
  /// only 001 there is nowhere to go, and
  /// nothing to erase.
  func ask() {
    if reached > 1 {
      album = Self.album(of: volume.spot)
      open(.levels)
    }
  }

  /// Start over, once confirmed twice:
  /// the save is wiped and 001 begins
  /// again.
  func restart() {
    guard page == .erase else {
      return
    }
    ledger.wipe()
    parked = nil
    volume = Volume(level: 1)
    deal()
    cards = Solitaire(deal: cards.deal + 1)
    sketch = Sketch()
    arrive()
  }

  /// Leaves a menu or a dialog. Back, on
  /// a file's window, closes it too.
  func back() {
    let target = volume.parent(of: page)
      ?? origin
    if let app = front, app != .menu,
      app != target.app {
      panes.removeAll { $0.app == app }
    }
    open(target)
  }

  /// Opens or closes the taskbar's menu
  /// over whatever window is showing. On
  /// 009 it is not the fly's at first.
  func toggle() {
    offered = nil
    grouped = false
    guard !seized else {
      retake()
      return
    }
    started.toggle()
  }
}

extension Station {
  /// The time the taskbar's clock shows.
  func time(_ now: Date) -> Date {
    ledger.store == nil ? Self.eve : now
  }

  /// Ten at night on the day of `now`: as
  /// wide as a time gets.
  static func wide(_ now: Date) -> Date {
    Calendar.current.date(
      bySettingHour: 22,
      minute: 0,
      second: 0,
      of: now
    ) ?? now
  }

  /// ScreenHost cancels this task whenever
  /// the user leaves the current page. The
  /// restart takes its time even with
  /// Reduce Motion: only a bar fills. The
  /// flies' pop-ups have no next page:
  /// they are carried off. Nor has the
  /// terminal, which closes itself after
  /// a little longer. A level change only
  /// waits: `SwarmView` moves by `timer`,
  /// so nothing else is drawn again.
  func animate(reduced: Bool) async {
    let start = cue
    let next = start.sequel
    let typing = start == .terminal
    guard !frozen,
      next != nil || start.carried
        || typing
    else { return }
    let pause = typing ? 110 : 40
    if next == volume.home {
      await glided(reduced)
      guard !Task.isCancelled, cue == start
      else { return }
    } else if !reduced || start.dark
      || typing {
      for frame in 1...32 {
        try? await Task.sleep(
          for: .milliseconds(pause)
        )
        guard !Task.isCancelled,
          cue == start
        else { return }
        step = frame
      }
    }
    guard let next else {
      if typing {
        vanish()
      } else {
        loot()
      }
      return
    }
    open(next)
    if next == volume.home {
      settle()
      notice = .balloon
      AccessibilityNotification
        .Announcement(volume.title).post()
    }
  }
}
