//
//  SessionManager.swift
//  MeshExpressive
//

import Foundation
import Combine

class SessionManager: ObservableObject {
    static let shared = SessionManager()

    private let defaults = UserDefaults.standard
    private let cancellables = Set<AnyCancellable>()

    @Published var isAuthenticated: Bool = false
    @Published var user: MeshUser?
    @Published var authToken: String?
    @Published var isAutoUpdatesAndCounterEnabled: Bool = false
    @Published var dismissedUpdateVersion: String? = nil

    private enum Keys {
        static let isAuthenticated = "mesh_authenticated"
        static let authToken = "mesh_auth_token"
        static let userData = "mesh_user_data"
        static let autoUpdatesEnabled = "mesh_auto_updates_enabled"
        static let dismissedUpdate = "mesh_dismissed_update"
    }

    private init() {
        loadPersisted()
    }

    private func loadPersisted() {
        isAuthenticated = defaults.bool(forKey: Keys.isAuthenticated)
        authToken = defaults.string(forKey: Keys.authToken)
        if let data = defaults.data(forKey: Keys.userData),
           let user = try? JSONDecoder().decode(MeshUser.self, from: data) {
            self.user = user
        }
        isAutoUpdatesAndCounterEnabled = defaults.bool(forKey: Keys.autoUpdatesEnabled)
        dismissedUpdateVersion = defaults.string(forKey: Keys.dismissedUpdate)
    }

    func saveAuth(token: String, user: MeshUser) {
        self.authToken = token
        self.user = user
        self.isAuthenticated = true
        defaults.set(true, forKey: Keys.isAuthenticated)
        defaults.set(token, forKey: Keys.authToken)
        if let encoded = try? JSONEncoder().encode(user) {
            defaults.set(encoded, forKey: Keys.userData)
        }
    }

    func logout() {
        authToken = nil
        user = nil
        isAuthenticated = false
        defaults.removeObject(forKey: Keys.isAuthenticated)
        defaults.removeObject(forKey: Keys.authToken)
        defaults.removeObject(forKey: Keys.userData)
    }

    func toggleAutoUpdates(enabled: Bool) {
        isAutoUpdatesAndCounterEnabled = false
        defaults.set(false, forKey: Keys.autoUpdatesEnabled)
    }

    func dismissUpdate(version: String) {
        dismissedUpdateVersion = version
        defaults.set(version, forKey: Keys.dismissedUpdate)
    }
}