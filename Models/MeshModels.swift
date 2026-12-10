//
//  MeshModels.swift
//  MeshExpressive
//

import Foundation

struct MeshUser: Codable, Identifiable {
    let id: String
    let name: String
    let email: String?
    let region: String?
    let school: String?
    let grade: String?
    let letter: String?
    let avatarUrl: String?
    let role: String
    let isAuthenticated: Bool
}

struct Mark: Codable, Identifiable {
    let id: String
    let subjectId: String
    let subjectName: String
    let value: Int
    let maxValue: Int
    let date: Date
    let type: String
    let weight: Double
    let teacherComment: String?
    let isAbsent: Bool
}

struct SubjectMarks: Codable, Identifiable {
    let id: String
    let subjectName: String
    let subjectColor: String
    let average: Double
    let marks: [Mark]
}

struct ScheduleLesson: Codable, Identifiable {
    let id: String
    let dayOfWeek: Int
    let timeStart: String
    let timeEnd: String
    let subjectName: String
    let teacherName: String
    let room: String?
    let subjectType: String
    let weekType: Int
}

struct ScheduleDay: Codable, Identifiable {
    let id: Int
    let date: Date
    let lessons: [ScheduleLesson]
}

struct Homework: Codable, Identifiable {
    let id: String
    let subjectName: String
    let subjectId: String
    let title: String
    let description: String?
    let dueDate: Date
    let isCompleted: Bool
    let priority: Int
    let attachments: [HomeworkAttachment]
}

struct HomeworkAttachment: Codable {
    let name: String
    let url: String
}

struct Event: Codable, Identifiable {
    let id: String
    let title: String
    let description: String?
    let date: Date
    let type: String
}

struct DashboardStats: Codable {
    let averageMark: Double
    let completedHomework: Int
    let totalHomework: Int
    let upcomingEvents: Int
    let attendancePercent: Double
}

struct GitHubReleaseInfo: Codable {
    let tagName: String
    let name: String
    let body: String
    let htmlUrl: String
    let apkDownloadUrl: String?
}

struct ApiResponse<T: Codable>: Codable {
    let success: Bool
    let data: T?
    let error: String?
}

struct AuthRequest: Codable {
    let login: String
    let password: String
    let region: String?
}

struct AuthResponse: Codable {
    let token: String
    let user: MeshUser
    let expiresAt: Date
}