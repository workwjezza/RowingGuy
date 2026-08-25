//
//  CelebrationView.swift
//  RowingTracker
//

import SwiftUI

struct CelebrationView: View {
    @State private var particles: [Particle] = []
    
    var body: some View {
        TimelineView(.animation(minimumInterval: 1/30)) { _ in
            Canvas { context, size in
                for particle in particles {
                    var ctx = context
                    ctx.opacity = particle.opacity
                    let pos = CGPoint(x: particle.x, y: particle.y)
                    ctx.draw(Text(particle.emoji).font(.system(size: particle.size)), at: pos)
                }
            }
            .onAppear { createParticles() }
        }
        .ignoresSafeArea()
    }
    
    private func createParticles() {
        let emojis = ["🚣", "🌊", "💧", "✨", "⭐"]
        let centerX = UIScreen.main.bounds.width / 2
        let centerY = UIScreen.main.bounds.height / 2
        
        for i in 0..<20 {
            let angle = Double.random(in: 0...(2 * .pi))
            let distance = Double.random(in: 50...200)
            particles.append(Particle(
                x: centerX, y: centerY,
                targetX: centerX + cos(angle) * distance,
                targetY: centerY + sin(angle) * distance,
                emoji: emojis.randomElement()!,
                size: Double.random(in: 20...40),
                delay: Double(i) * 0.02
            ))
        }
        
        withAnimation(.easeOut(duration: 1.0)) {
            for i in particles.indices {
                particles[i].x = particles[i].targetX
                particles[i].y = particles[i].targetY
                particles[i].opacity = 0
            }
        }
    }
}

struct Particle: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var targetX: CGFloat
    var targetY: CGFloat
    var emoji: String
    var size: CGFloat
    var opacity: Double = 1.0
    var delay: Double
}
