//
//  Activity.swift
//  HabitTracker
//
//  Created by Ryan on 18/09/2025.
//

import SwiftUI

// 
struct Activity: Codable, Equatable, Identifiable, Hashable {
    var id: UUID = UUID()
    var title: String
    var description: String
    var completions: Int = 0
}
