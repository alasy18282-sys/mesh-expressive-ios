//
//  MeshExpressiveApp.swift
//  MeshExpressive
//
//  iOS-порт «Дневник МЭШ» (mesh_expressive 2.9.7).
//  Дизайн — Material Design 3 из Android-источника.
//  Проверка обновлений отключена.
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

// MARK: - Основная навигация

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
    @State private var selection: MainTab = .dashboard

    var body: some View {
        TabView(selection: $selection) {
            NavigationView {
                DashboardScreen()
                    .navigationBarHidden(true)
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .tabItem {
                Image(systemName: MainTab.dashboard.icon)
                Text(MainTab.dashboard.title)
            }
            .tag(MainTab.dashboard)

            NavigationView {
                ScheduleScreen()
                    .navigationBarHidden(true)
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .tabItem {
                Image(systemName: MainTab.schedule.icon)
                Text(MainTab.schedule.title)
            }
            .tag(MainTab.schedule)

            NavigationView {
                HomeworkScreen()
                    .navigationBarHidden(true)
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .tabItem {
                Image(systemName: MainTab.homework.icon)
                Text(MainTab.homework.title)
            }
            .tag(MainTab.homework)

            NavigationView {
                MarksScreen()
                    .navigationBarHidden(true)
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .tabItem {
                Image(systemName: MainTab.marks.icon)
                Text(MainTab.marks.title)
            }
            .tag(MainTab.marks)

            NavigationView {
                MoreScreen()
                    .navigationBarHidden(true)
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .tabItem {
                Image(systemName: MainTab.more.icon)
                Text(MainTab.more.title)
            }
            .tag(MainTab.more)
        }
        .accentColor(theme.primary)
    }
}
