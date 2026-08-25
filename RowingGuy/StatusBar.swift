//
//  StatusBar.swift
//  RowingTracker
//

import SwiftUI

struct StatusBar: View {
    let yearCount: Int
    let daysSinceLastRow: String
    
    private var currentDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter.string(from: Date())
    }
    
    var body: some View {
        HStack(spacing: 0) {
            HStack(spacing: 6) {
                Text(currentDate)
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            HStack(spacing: 6) {
                Text("\(yearCount)")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
                Text("🚣")
                    .font(.system(size: 18))
            }
            .frame(maxWidth: .infinity, alignment: .center)
            
            VStack(alignment: .trailing, spacing: 0) {
                Text(daysSinceLastRow)
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .foregroundStyle(.primary)
                Text("since last")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }
}
