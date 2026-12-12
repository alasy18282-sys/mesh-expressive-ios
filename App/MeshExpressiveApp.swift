//
//  MeshExpressiveApp.swift
//  MeshExpressive
//
//  iOS-порт «Дневник МЭШ». Дизайн: Сферум + Liquid Glass.
//  Вход — простой переход на school.mos.ru.
//

import SwiftUI
import UIKit

@main
struct MeshExpressiveApp: App {
    @StateObject private var session = SessionManager.shared
    @StateObject private var theme = AppTheme.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(session)
                .environmentObject(theme)
                .preferredColorScheme(theme.isDark ? .dark : .light)
                .onAppear { theme.applyAppearance() }
        }
    }
}

struct RootView: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    var body: some View {
        Group {
            if session.isAuthenticated {
                MainTabView()
                    .transition(.opacity)
            } else {
                AuthScreen()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: session.isAuthenticated)
    }
}

// MARK: - Основная навигация (5 вкладок + хаб «Ещё»)

enum MainTab: Int, CaseIterable, Identifiable {
    case dashboard
    case schedule
    case homework
    case marks
    case more

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .dashboard: return "Главная"
        case .schedule: return "Расписание"
        case .homework: return "Задания"
        case .marks: return "Оценки"
        case .more: return "Ещё"
        }
    }

    var icon: String {
        switch self {
        case .dashboard: return "house.fill"
        case .schedule: return "calendar"
        case .homework: return "checklist"
        case .marks: return "star.fill"
        case .more: return "square.grid.2x2.fill"
        }
    }
}

struct MainTabView: View {
    @EnvironmentObject var theme: AppTheme

    var body: some View {
        Group {
            if theme.selectedTab == .home {
                AnyView(DashboardScreen())
            } else if theme.selectedTab == .calendar {
                AnyView(ScheduleScreen())
            } else if theme.selectedTab == .tasks {
                AnyView(HomeworkScreen())
            } else if theme.selectedTab == .stars {
                AnyView(MarksScreen())
            } else {
                AnyView(MoreScreen())
            }
        }
    }
}
