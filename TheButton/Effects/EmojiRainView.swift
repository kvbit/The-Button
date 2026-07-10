import SwiftUI

/// Falling emoji rain effect.
struct EmojiRainView: View {
    let emojis: [String]
    @State private var drops: [EmojiDrop] = []

    struct EmojiDrop: Identifiable {
        let id = UUID()
        var emoji: String
        var x: CGFloat
        var y: CGFloat
        var speed: CGFloat
    }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                ForEach(drops) { drop in
                    Text(drop.emoji)
                        .font(.system(size: 28))
                        .position(x: drop.x, y: drop.y)
                }
            }
            .onAppear {
                drops = (0..<40).map { _ in
                    EmojiDrop(
                        emoji: emojis.randomElement() ?? "🎉",
                        x: CGFloat.random(in: 0...geo.size.width),
                        y: CGFloat.random(in: -geo.size.height...0),
                        speed: CGFloat.random(in: 2...6)
                    )
                }
                Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { timer in
                    for i in drops.indices {
                        drops[i].y += drops[i].speed
                        if drops[i].y > geo.size.height + 50 {
                            drops[i].y = -30
                            drops[i].x = CGFloat.random(in: 0...geo.size.width)
                        }
                    }
                }
            }
        }
        .allowsHitTesting(false)
    }
}
