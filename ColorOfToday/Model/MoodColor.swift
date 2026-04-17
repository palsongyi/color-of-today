//
//  MoodColor.swift
//  ColorOfToday
//
//  Created by songyi yang on 2026/04/17.
//

import SwiftUI

enum MoodGroup {
    case bad, neutral, good
}

enum MoodColor: String, CaseIterable, Identifiable {
    case gray, blue, purple
    case beige, mint
    case yellow, orange, pink

    var id: String { rawValue }

    var group: MoodGroup {
        switch self {
        case .gray, .blue, .purple: return .bad
        case .beige, .mint: return .neutral
        case .yellow, .orange, .pink: return .good
        }
    }

    var color: Color {
        switch self {
        case .gray: return .gray
        case .blue: return .blue
        case .purple: return .purple
        case .beige: return Color(red: 0.9, green: 0.85, blue: 0.75)
        case .mint: return .mint
        case .yellow: return .yellow
        case .orange: return .orange
        case .pink: return .pink
        }
    }
}
