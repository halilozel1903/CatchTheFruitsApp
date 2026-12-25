import Foundation
import Observation

/// The rules of the game: one fruit is on the board, it moves on its own, and each fruit counts once.
@MainActor
@Observable
final class Game {
    static let fruits = ["apple", "bananas", "cherry", "grapes", "kiwi", "orange", "pear", "strawberry", "watermelon"]
    static let places = 9
    static let duration = 20

    struct Fruit: Equatable {
        let name: String
        let place: Int
    }

    private(set) var fruit: Fruit?
    private(set) var score = 0
    private(set) var remainingTime = Game.duration
    private(set) var isRunning = false
    private(set) var isOver = false
    private(set) var highScore: Int

    @ObservationIgnored private let defaults: UserDefaults
    /// Half seconds since the start.
    @ObservationIgnored private var ticks = 0

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        highScore = defaults.integer(forKey: "highScore")
    }

    func start() {
        score = 0
        ticks = 0
        remainingTime = Self.duration
        isOver = false
        isRunning = true
        moveFruit()
    }

    /// Runs the clock until the game is over or the task is cancelled, for example in the background.
    func run() async {
        while isRunning {
            do { try await Task.sleep(for: .milliseconds(500)) } catch { return }
            tick()
        }
    }

    /// Half a second passed.
    func tick() {
        guard isRunning else { return }
        ticks += 1
        remainingTime = Self.duration - ticks / 2
        if remainingTime == 0 {
            finish()
        } else {
            moveFruit()
        }
    }

    /// Counts the fruit and takes it off the board, so the same fruit can't be caught twice.
    func catchFruit() {
        guard isRunning, fruit != nil else { return }
        score += 1
        fruit = nil
    }

    private func moveFruit() {
        // Always another place, so that the player sees it move.
        let place = (0..<Self.places).filter { $0 != fruit?.place }.randomElement() ?? 0
        fruit = Fruit(name: Self.fruits.randomElement() ?? "apple", place: place)
    }

    private func finish() {
        isRunning = false
        isOver = true
        fruit = nil
        if score > highScore {
            highScore = score
            defaults.set(score, forKey: "highScore")
        }
    }
}
