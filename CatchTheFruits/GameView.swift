import SwiftUI

struct GameView: View {
    @State private var game = Game()
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        VStack(spacing: 24) {
            Text("Catch the Fruits").font(.largeTitle.bold())
            HStack {
                Value(title: "Time", value: game.remainingTime)
                Value(title: "Score", value: game.score)
                Value(title: "High score", value: game.highScore)
            }
            board
            Spacer()
            if game.isOver {
                Text("Time's up! You caught \(game.score).").font(.title3)
            }
            Button(game.isOver ? "Play again" : "Start", action: game.start)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .opacity(game.isRunning ? 0 : 1)
        }
        .padding()
        .sensoryFeedback(.increase, trigger: game.score)
        // The clock stops in the background and goes on after it.
        .task(id: game.isRunning && scenePhase == .active) {
            if scenePhase == .active { await game.run() }
        }
    }

    private var board: some View {
        LazyVGrid(columns: Array(repeating: GridItem(spacing: 12), count: 3), spacing: 12) {
            ForEach(0..<Game.places, id: \.self) { place in
                RoundedRectangle(cornerRadius: 16)
                    .fill(.green.opacity(0.15))
                    .aspectRatio(1, contentMode: .fit)
                    .overlay {
                        if let fruit = game.fruit, fruit.place == place {
                            Image(fruit.name)
                                .resizable()
                                .scaledToFit()
                                .padding(12)
                                .contentShape(.rect)
                                // Counts when the finger comes down, without waiting for it to lift.
                                .onLongPressGesture(minimumDuration: 0, perform: game.catchFruit)
                                .accessibilityLabel(fruit.name)
                                .accessibilityIdentifier("fruit")
                                .accessibilityAddTraits(.isButton)
                        }
                    }
            }
        }
        .frame(maxWidth: 480)
    }
}

private struct Value: View {
    let title: String
    let value: Int

    var body: some View {
        VStack {
            Text("\(value)").font(.title.bold().monospacedDigit())
            Text(title).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    GameView()
}
