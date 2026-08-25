//
//  RowingSession.swift
//  RowingTracker
//

import Foundation

struct RowingSession: Identifiable, Codable {
    var id = UUID()
    var date: Date
    var minutes: Int
}
