//
//  MeshService.swift
//  MeshExpressive
//
//  Сетевой слой. Проверка обновлений отключена по протоколу МОРН.
//

import Foundation

enum MeshServiceError: LocalizedError {
    case invalidCredentials
    case network

    var errorDescription: String? {
        switch self {
        case .invalidCredentials: return "Неверный логин или пароль"
        case .network: return "Нет соединения с сервером МЭШ"
        }
    }
}

final class MeshService {
    static let shared = MeshService()

    private init() {}

    /// Проверка обновлений полностью отключена.
    func checkForUpdates() -> String? {
        nil
    }

    /// Вход. В публичной сборке используется демо-профиль:
    /// реальная авторизация МЭШ требует OAuth-редиректа ЕСИА.
    func login(login: String, password: String, region: String?) async throws -> StudentProfile {
        try await Task.sleep(nanoseconds: 700_000_000)

        let trimmed = login.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, !password.isEmpty else {
            throw MeshServiceError.invalidCredentials
        }
        return DemoData.profile
    }
}
