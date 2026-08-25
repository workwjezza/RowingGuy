//
//  EmojiGrid.swift
//  RowingTracker
//

import SwiftUI

struct EmojiGrid: View {
    let sessions: [RowingSession]
    let onSelect: (RowingSession) -> Void
    
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    private let emojis = ["🚣", "🚣‍♂️", "🚣‍♀️", "🛶", "⛵", "🌊"]
    
    var body: some View {
        Group {
            if sessions.isEmpty {
                // Empty state - shows hint to user
                VStack(spacing: 12) {
                    Spacer()
                    Text("🚣‍♂️")
                        .font(.system(size: 48))
                        .opacity(0.3)
                    Text("No rowing sessions yet")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(.secondary)
                    Text("Set your minutes and tap Enter to log your first session!")
                        .font(.system(size: 13))
                        .foregroundStyle(.tertiary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                // Grid with rowing sessions
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(Array(sessions.enumerated()), id: \.element.id) { index, session in
                            EmojiCell(
                                emoji: emojis[index % emojis.count],
                                session: session,
                                onTap: { onSelect(session) }
                            )
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .padding(.bottom, 20) // Extra padding for home indicator area
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct EmojiCell: View {
    let emoji: String
    let session: RowingSession
    let onTap: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: onTap) {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.ultraThinMaterial)
                    .opacity(0.5)
                
                Text(emoji)
                    .font(.system(size: 44))
                    .scaleEffect(isPressed ? 0.9 : 1.0)
            }
            .frame(height: 80)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(EmojiButtonStyle())
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
    }
}

struct EmojiButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.8 : 1.0)
    }
}
