//
//  CircularSlider.swift
//  RowingTracker
//

import SwiftUI

struct CircularSlider: View {
    @Binding var value: Double
    let maxValue: Double = 45
    let size: CGFloat = 260
    let lineWidth: CGFloat = 24
    
    @State private var isDragging = false
    
    private var progress: Double {
        value / maxValue
    }
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.15), style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
            
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.cyan.opacity(0.8), Color.blue.opacity(0.9)]),
                        center: .center,
                        startAngle: .degrees(-90),
                        endAngle: .degrees(270)
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: value)
            
            Circle()
                .fill(.ultraThinMaterial)
                .frame(width: size - lineWidth * 2 - 20, height: size - lineWidth * 2 - 20)
            
            Circle()
                .fill(Color.white.opacity(0.5))
                .frame(width: size - lineWidth * 2 - 20, height: size - lineWidth * 2 - 20)
                .shadow(color: Color.black.opacity(0.08), radius: 20, x: 0, y: 10)
            
            VStack(spacing: 4) {
                Text("\(Int(value))")
                    .font(.system(size: 72, weight: .thin, design: .rounded))
                    .foregroundStyle(.primary)
                    .contentTransition(.numericText())
                
                Text("minutes")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .textCase(.uppercase)
            }
            
            ThumbHandle(progress: progress, radius: (size - lineWidth) / 2, size: 36)
                .offset(y: isDragging ? -2 : 0)
                .animation(.spring(response: 0.3), value: isDragging)
        }
        .frame(width: size, height: size)
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { gesture in
                    isDragging = true
                    updateValue(from: gesture.location, in: size)
                }
                .onEnded { _ in
                    isDragging = false
                    withAnimation(.spring(response: 0.3)) {
                        value = round(value)
                    }
                }
        )
    }
    
    private func updateValue(from location: CGPoint, in size: CGFloat) {
        let center = CGPoint(x: size / 2, y: size / 2)
        let dx = location.x - center.x
        let dy = location.y - center.y
        
        var angle = atan2(dy, dx)
        angle = angle + .pi / 2
        if angle < 0 { angle += 2 * .pi }
        
        let newValue = (angle / (2 * .pi)) * maxValue
        value = min(max(newValue, 0), maxValue)
    }
}

struct ThumbHandle: View {
    let progress: Double
    let radius: CGFloat
    let size: CGFloat
    
    var body: some View {
        let angle = progress * 2 * .pi - .pi / 2
        let x = cos(angle) * radius
        let y = sin(angle) * radius
        
        Circle()
            .fill(LinearGradient(colors: [Color.white, Color.gray.opacity(0.2)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .frame(width: size, height: size)
            .shadow(color: Color.black.opacity(0.15), radius: 6, x: 0, y: 3)
            .overlay(Circle().stroke(Color.white.opacity(0.8), lineWidth: 2))
            .offset(x: x, y: y)
    }
}
