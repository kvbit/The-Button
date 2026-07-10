import SwiftUI

/// Tap as fast as you can in 10 seconds.
struct TapFastGameView: View {
    let onComplete: (Bool) -> Void

    @State private var tapCount = 0
    @State private var timeLeft = 10
    @State private var isRunning = true

    var body: some View {
        VStack(spacing: 24) {
            Text("Taps: \(tapCount)")
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
            Text("Time: \(timeLeft)s")
                .font(.title3)
                .foregroundStyle(.white.opacity(0.7))

            Button {
                tapCount += 1
            } label: {
                Text("TAP!")
                    .font(.title.bold())
                    .frame(width: 150, height: 150)
                    .background(.red, in: Circle())
                    .foregroundStyle(.white)
            }
            .disabled(!isRunning)
        }
        .onAppear { startTimer() }
    }

    private func startTimer() {
        Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
            timeLeft -= 1
            if timeLeft <= 0 {
                timer.invalidate()
                isRunning = false
                onComplete(tapCount >= 20)
            }
        }
    }
}

/// Catch the falling object.
struct CatchObjectGameView: View {
    let onComplete: (Bool) -> Void

    @State private var objectY: CGFloat = 0
    @State private var catcherX: CGFloat = 150
    @State private var caught = 0
    @State private var missed = 0

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Text("⭐")
                    .font(.system(size: 40))
                    .position(x: geo.size.width / 2, y: objectY)

                Text("🧺")
                    .font(.system(size: 50))
                    .position(x: catcherX, y: geo.size.height - 80)
            }
            .gesture(
                DragGesture()
                    .onChanged { value in
                        catcherX = min(max(40, value.location.x), geo.size.width - 40)
                    }
            )
            .onAppear { startGame(size: geo.size) }
        }
        .frame(height: 400)
    }

    private func startGame(size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { timer in
            objectY += 5
            let dist = abs(catcherX - size.width / 2)
            if objectY > size.height - 100 {
                if dist < 60 { caught += 1 } else { missed += 1 }
                objectY = 0
            }
            if caught + missed >= 5 {
                timer.invalidate()
                onComplete(caught >= 3)
            }
        }
    }
}

/// Simple memory color match game.
struct MemoryGameView: View {
    let onComplete: (Bool) -> Void

    @State private var sequence: [Int] = []
    @State private var playerIndex = 0
    @State private var highlighted: Int? = nil
    @State private var colors: [Color] = [.red, .blue, .green, .yellow]

    var body: some View {
        VStack(spacing: 16) {
            Text("Repeat the pattern!")
                .foregroundStyle(.white)
            LazyVGrid(columns: [GridItem(), GridItem()], spacing: 16) {
                ForEach(0..<4, id: \.self) { i in
                    RoundedRectangle(cornerRadius: 12)
                        .fill(colors[i])
                        .frame(height: 80)
                        .opacity(highlighted == i ? 1 : 0.5)
                        .onTapGesture { handleTap(i) }
                }
            }
            .padding()
        }
        .onAppear { startRound() }
    }

    private func startRound() {
        sequence = (0..<3).map { _ in Int.random(in: 0...3) }
        showSequence()
    }

    private func showSequence() {
        var delay = 0.0
        for index in sequence {
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                highlighted = index
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    highlighted = nil
                }
            }
            delay += 0.6
        }
    }

    private func handleTap(_ index: Int) {
        if sequence[playerIndex] == index {
            playerIndex += 1
            if playerIndex >= sequence.count {
                onComplete(true)
            }
        } else {
            onComplete(false)
        }
    }
}

/// Reaction time test.
struct ReactionTestGameView: View {
    let onComplete: (Bool) -> Void

    @State private var state: ReactionState = .waiting
    @State private var startTime: Date?
    @State private var reactionMS: Int?

    enum ReactionState { case waiting, ready, tapped, done }

    var body: some View {
        VStack(spacing: 20) {
            Text(state == .ready ? "TAP NOW!" : state == .waiting ? "Wait for green..." : "Reaction: \(reactionMS ?? 0)ms")
                .font(.title2.bold())
                .foregroundStyle(state == .ready ? .green : .white)

            Button {
                handleTap()
            } label: {
                RoundedRectangle(cornerRadius: 16)
                    .fill(state == .ready ? Color.green : Color.gray)
                    .frame(width: 200, height: 200)
            }
            .disabled(state == .done)
        }
        .onAppear { scheduleReady() }
    }

    private func scheduleReady() {
        DispatchQueue.main.asyncAfter(deadline: .now() + Double.random(in: 1...3)) {
            state = .ready
            startTime = Date()
        }
    }

    private func handleTap() {
        guard state == .ready, let start = startTime else {
            if state == .waiting { onComplete(false) }
            return
        }
        reactionMS = Int(Date().timeIntervalSince(start) * 1000)
        state = .done
        onComplete((reactionMS ?? 999) < 400)
    }
}

/// Find the hidden mini button.
struct FindHiddenButtonGameView: View {
    let onComplete: (Bool) -> Void

    @State private var buttonPosition: CGPoint = .zero
    @State private var found = false

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Text("Find the tiny button!")
                    .font(.caption)
                    .foregroundStyle(.white)
                    .position(x: geo.size.width / 2, y: 30)

                if !found {
                    Circle()
                        .fill(.red.opacity(0.8))
                        .frame(width: 30, height: 30)
                        .position(buttonPosition)
                        .onTapGesture {
                            found = true
                            onComplete(true)
                        }
                }
            }
            .onAppear {
                buttonPosition = CGPoint(
                    x: CGFloat.random(in: 40...(geo.size.width - 40)),
                    y: CGFloat.random(in: 60...(geo.size.height - 40))
                )
                DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
                    if !found { onComplete(false) }
                }
            }
        }
        .frame(height: 350)
    }
}

/// Dodge falling obstacles.
struct AvoidObstaclesGameView: View {
    let onComplete: (Bool) -> Void

    @State private var playerX: CGFloat = 150
    @State private var obstacles: [CGPoint] = []
    @State private var survived = 0

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Text("🚀")
                    .font(.system(size: 40))
                    .position(x: playerX, y: geo.size.height - 60)

                ForEach(obstacles.indices, id: \.self) { i in
                    Text("💥")
                        .font(.system(size: 30))
                        .position(obstacles[i])
                }
            }
            .gesture(
                DragGesture()
                    .onChanged { playerX = min(max(30, $0.location.x), geo.size.width - 30) }
            )
            .onAppear { runGame(size: geo.size) }
        }
        .frame(height: 400)
    }

    private func runGame(size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { timer in
            if Int.random(in: 0...20) == 0 {
                obstacles.append(CGPoint(x: CGFloat.random(in: 30...(size.width - 30)), y: 0))
            }
            for i in obstacles.indices {
                obstacles[i].y += 6
            }
            obstacles.removeAll { $0.y > size.height }

            for obs in obstacles {
                if abs(obs.x - playerX) < 30 && obs.y > size.height - 90 {
                    timer.invalidate()
                    onComplete(false)
                    return
                }
            }

            survived += 1
            if survived > 200 {
                timer.invalidate()
                onComplete(true)
            }
        }
    }
}
