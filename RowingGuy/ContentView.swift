//
//  ContentView.swift
//  RowingTracker
//

import SwiftUI

struct ContentView: View {
    @State private var store = RowingStore()
    @State private var sliderValue: Double = 20
    @State private var selectedSession: RowingSession? = nil
    @State private var showCelebration = false
    
    var body: some View {
        ZStack {
            // White background extends to all edges (no black bars)
            Color.white.ignoresSafeArea()
            
            // Main content respects safe areas but fills the screen
            VStack(spacing: 0) {
                // Header positioned right under the status bar/Dynamic Island
                StatusBar(yearCount: store.yearCount, daysSinceLastRow: store.formattedDaysSinceLastRow)
                    .padding(.top, 8)
                    .padding(.horizontal, 20)
                
                // Circular slider - centered in available space
                VStack(spacing: 20) {
                    CircularSlider(value: $sliderValue)
                        .frame(maxHeight: 320)
                    
                    // Enter button
                    Button(action: submitSession) {
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 20))
                            Text("Enter")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 16)
                        .background(
                            Capsule()
                                .fill(LinearGradient(
                                    colors: [Color.blue.opacity(0.8), Color.cyan.opacity(0.7)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                ))
                        )
                        .shadow(color: Color.blue.opacity(0.3), radius: 15, x: 0, y: 8)
                    }
                    .buttonStyle(EnterButtonStyle())
                }
                .padding(.vertical, 16)
                
                // Divider between input and grid
                Divider()
                    .opacity(0.3)
                    .padding(.horizontal, 40)
                
                // Emoji grid fills remaining space at bottom
                EmojiGrid(sessions: store.sessions, onSelect: { session in
                    withAnimation(.spring(response: 0.35)) { selectedSession = session }
                })
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            
            // Overlays
            if let session = selectedSession {
                SessionDetailSheet(
                    session: session,
                    onDismiss: { selectedSession = nil },
                    onDelete: {
                        store.deleteSession(session)
                        selectedSession = nil
                    }
                )
                .transition(.opacity)
                .zIndex(1)
            }
            
            if showCelebration {
                CelebrationView()
                    .zIndex(2)
                    .allowsHitTesting(false)
            }
        }
    }
    
    private func submitSession() {
        let minutes = Int(round(sliderValue))
        guard minutes > 0 else { return }
        store.addSession(minutes: minutes)
        withAnimation { showCelebration = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation { showCelebration = false }
        }
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}

struct EnterButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.spring(response: 0.2), value: configuration.isPressed)
    }
}
