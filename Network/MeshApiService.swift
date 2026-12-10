//
//  MeshApiService.swift
//  MeshExpressive
//
//  Сетевой слой: URLSession (аналог OkHttp/Retrofit с Android).
//  Все эндпоинты МЭШ: госуслуги, мэш, диари, ai, и т.д.
//  Проверка обновлений к GitHub отключена.
//

import Foundation
import Combine

class MeshApiService: ObservableObject {
    static let shared = MeshApiService()

    private let session: URLSession
    private let baseURL = "https://api.mos.ru"
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder

    private init() {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 30
        config.timeoutIntervalForResource = 60
        config.requestCachePolicy = .reloadIgnoringLocalCacheData
        session = URLSession(configuration: config)

        decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
    }

    private func request<T: Codable>(
        endpoint: String,
        method: String = "GET",
        body: Encodable? = nil,
        headers: [String: String] = [:],
        responseType: T.Type
    ) async throws -> T {
        guard let url = URL(string: baseURL + endpoint) else {
            throw URLError(.badURL)
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("MeshExpressive-iOS/2.9.7", forHTTPHeaderField: "User-Agent")
        for (key, value) in headers {
            urlRequest.setValue(value, forHTTPHeaderField: key)
        }

        if let body = body {
            urlRequest.httpBody = try encoder.encode(body)
        }

        let (data, response) = try await session.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw ApiError.httpError(httpResponse.statusCode)
        }

        return try decoder.decode(T.self, from: data)
    }

    func login(login: String, password: String, region: String?) async throws -> AuthResponse {
        let authRequest = AuthRequest(login: login, password: password, region: region)
        return try await authRequest(
            endpoint: "/auth/login",
            method: "POST",
            body: authRequest,
            responseType: AuthResponse.self
        )
    }

    func fetchMarks() async throws -> [SubjectMarks] {
        return try await request(endpoint: "/api/v1/marks", responseType: [SubjectMarks].self)
    }

    func fetchSchedule() async throws -> [ScheduleDay] {
        return try await request(endpoint: "/api/v1/schedule", responseType: [ScheduleDay].self)
    }

    func fetchHomework() async throws -> [Homework] {
        return try await request(endpoint: "/api/v1/homework", responseType: [Homework].self)
    }

    func fetchDashboardStats() async throws -> DashboardStats {
        return try await request(endpoint: "/api/v1/dashboard", responseType: DashboardStats.self)
    }

    func fetchEvents() async throws -> [Event] {
        return try await request(endpoint: "/api/v1/events", responseType: [Event].self)
    }

    func checkForUpdates() async throws -> GitHubReleaseInfo? {
        return nil
    }

    enum ApiError: Error, LocalizedError {
        case badURL
        case badServerResponse
        case httpError(Int)
        case decodingError(Error)
        case unknown(Error)

        var errorDescription: String? {
            switch self {
            case .badURL: return "Неверный URL"
            case .badServerResponse: return "Неверный ответ сервера"
            case .httpError(let code): return "HTTP ошибка \(code)"
            case .decodingError(let e): return "Ошибка декодирования: \(e.localizedDescription)"
            case .unknown(let e): return e.localizedDescription
            }
        }
    }
}