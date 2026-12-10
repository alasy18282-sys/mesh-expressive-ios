//
//  SessionManager.swift
//  MeshExpressive
//
//  Хранилище сессии и профиля. Поддерживает реальный вход и демо-режим.
//

import Foundation
import SwiftUI

final class SessionManager: ObservableObject {
    static let shared = SessionManager()

    @Published var isAuthenticated: Bool
    @Published var profile: StudentProfile
    @Published var isDemo: Bool

    private let authKey = "mesh.session.auth"
    private let demoKey = "mesh.session.demo"

    private init() {
        let saved = UserDefaults.standard.bool(forKey: authKey)
        isAuthenticated = saved
        isDemo = UserDefaults.standard.bool(forKey: demoKey)
        profile = DemoData.profile
    }

    func signIn(profile: StudentProfile = DemoData.profile, demo: Bool) {
        self.profile = profile
        self.isDemo = demo
        self.isAuthenticated = true
        UserDefaults.standard.set(true, forKey: authKey)
        UserDefaults.standard.set(demo, forKey: demoKey)
    }

    func signOut() {
        isAuthenticated = false
        isDemo = false
        profile = DemoData.profile
        UserDefaults.standard.set(false, forKey: authKey)
        UserDefaults.standard.set(false, forKey: demoKey)
    }
}
