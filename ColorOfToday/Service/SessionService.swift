//
//  SesstionService.swift
//  ColorOfToday
//
//  Created by songyi yang on 2026/04/17.
//

import Foundation
import Combine

class SessionService: ObservableObject {
    static let shared = SessionService()

    @Published var isLoggedIn: Bool = false

    private let lastLoginKey = "lastLoginDate"

    func login() {
        isLoggedIn = true
        UserDefaults.standard.set(Date(), forKey: lastLoginKey)
    }

    func logout() {
        isLoggedIn = false
    }

    func checkSession() {
        guard let last = UserDefaults.standard.object(forKey: lastLoginKey) as? Date else {
            isLoggedIn = false
            return
        }

        let diff = Date().timeIntervalSince(last)
        let days = diff / (60 * 60 * 24)

        if days > 15 {
            logout()
        } else {
            isLoggedIn = true
        }
    }
}
