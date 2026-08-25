//
//  SessionDetailSheet.swift
//  RowingTracker
//

import SwiftUI

struct SessionDetailSheet: View {
    let session: RowingSession
    let onDismiss: () -> Void
    let onDelete: () -> Void
    
    @State private var dragOffset: CGFloat = 0
    @State private var isVisible = false
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d"
        return formatter.string(from: session.date)
    }
    
    private var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: session.date)
    }
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.001).onTapGesture { dismiss() }
            
            VStack(spacing: 0) {
                RoundedRectangle(cornerRadius: 2.5).fill(Color.gray.opacity(0.4)).frame(width: 36, height: 5).padding(.top, 12).padding(.bottom, 20)
                
                Text(formattedDate).font(.system(size: 24, weight: .semibold, design: .rounded)).foregroundStyle(.primary)
                Text(formattedTime).font(.system(size: 17, weight: .medium)).foregroundStyle(.secondary).padding(.top, 4)
                
                Spacer().frame(height: 40)
                
                ZStack {
                    RoundedRectangle(cornerRadius: 30).fill(.ultraThinMaterial).frame(width: 180, height: 180)
                    RoundedRectangle(cornerRadius: 30).stroke(Color.white.opacity(0.3), lineWidth: 1).frame(width: 180, height: 180)
                    
                    VStack(spacing: 8) {
                        Text("\(session.minutes)").font(.system(size: 72, weight: .thin, design: .rounded)).foregroundStyle(.primary)
                        Text("minutes").font(.system(size: 15, weight: .medium)).foregroundStyle(.secondary).tracking(1).textCase(.uppercase)
                    }
                }
                
                Spacer().frame(height: 40)
                Text("🚣").font(.system(size: 80))
                Spacer().frame(height: 30)
                
                Button(action: { withAnimation(.spring(response: 0.3)) { onDelete() } }) {
                    HStack(spacing: 8) {
                        Image(systemName: "trash").font(.system(size: 16, weight: .semibold))
                        Text("Delete Entry").font(.system(size: 17, weight: .semibold))
                    }
                    .foregroundStyle(.red.opacity(0.8))
                    .padding(.horizontal, 24).padding(.vertical, 14)
                    .background(Capsule().fill(.ultraThinMaterial))
                }
                
                Spacer()
            }
            .frame(maxWidth: .infinity).frame(height: 480)
            .background(RoundedRectangle(cornerRadius: 40).fill(.thinMaterial).overlay(RoundedRectangle(cornerRadius: 40).stroke(Color.white.opacity(0.2), lineWidth: 1)))
            .padding(.horizontal, 16)
            .offset(y: dragOffset + (isVisible ? 0 : 400))
            .animation(.spring(response: 0.4, dampingFraction: 0.85), value: isVisible)
            .animation(.spring(response: 0.3, dampingFraction: 0.9), value: dragOffset)
            .gesture(
                DragGesture()
                    .onChanged { value in if value.translation.height > 0 { dragOffset = value.translation.height * 0.5 } }
                    .onEnded { value in if value.translation.height > 100 { dismiss() } else { withAnimation { dragOffset = 0 } } }
            )
        }
        .onAppear { withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) { isVisible = true } }
    }
    
    private func dismiss() {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.9)) { isVisible = false }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { onDismiss() }
    }
}
