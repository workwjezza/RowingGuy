//
//  RowingStore.swift
//  RowingTracker
//

import Foundation
import SwiftUI

@Observable
class RowingStore {
    var sessions: [RowingSession] = []
    
    private let defaults = UserDefaults.standard
    private let sessionsKey = "rowing_sessions_v1"
    
    init() {
        loadSessions()
    }
    
    func addSession(minutes: Int) {
        let session = RowingSession(date: Date(), minutes: minutes)
        sessions.insert(session, at: 0)
        saveSessions()
    }
    
    func deleteSession(_ session: RowingSession) {
        sessions.removeAll { $0.id == session.id }
        saveSessions()
    }
    
    var yearCount: Int {
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: Date())
        return sessions.filter { session in
            calendar.component(.year, from: session.date) == currentYear
        }.count
    }
    
    var daysSinceLastRow: Int? {
        guard let lastSession = sessions.first else { return nil }
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: lastSession.date, to: Date())
        return components.day
    }
    
    var formattedDaysSinceLastRow: String {
        guard let days = daysSinceLastRow else { return "—" }
        if days == 0 {
            return "Today"
        } else if days == 1 {
            return "1 day"
        } else {
            return "\(days) days"
        }
    }
    
    private func loadSessions() {
        guard let data = defaults.data(forKey: sessionsKey),
              let decoded = try? JSONDecoder().decode([RowingSession].self, from: data) else {
            return
        }
        sessions = decoded
    }
    
    private func saveSessions() {
        guard let data = try? JSONEncoder().encode(sessions) else { return }
        defaults.set(data, forKey: sessionsKey)
    }
}
