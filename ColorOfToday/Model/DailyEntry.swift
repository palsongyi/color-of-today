//
//  Daily.swift
//  ColorOfToday
//
//  Created by songyi yang on 2026/04/17.
//

import Foundation

struct DailyEntry: Identifiable {
    let id = UUID()
    let date: Date
    var color: MoodColor
    var memo: String? // 7자 제한
}
