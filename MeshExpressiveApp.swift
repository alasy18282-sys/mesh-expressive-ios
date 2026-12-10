//
//  MeshExpressiveApp.swift
//  MeshExpressive
//
//  iOS порт клиента Дневник МЭШ (mesh_expressive 2.9.7)
//  Дизайн и функционал перенесены с Android-источника.
//  Проверка обновлений отключена по протоколу МОРН.
//

import SwiftUI

@main
struct MeshExpressiveApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var session = SessionManager.shared
    @StateObject private var theme = AppTheme.shared

    var body: some Scene {
        WindowGroup {
            Group {
                if session.isAuthenticated {
                    MainTabView()
                } else {
                    AuthScreen()
                }
            }
            .environmentObject(session)
            .environmentObject(theme)
            .preferredColorScheme(theme.colorScheme)
            .onAppear {
                AppTheme.shared.applyAppearance()
            }
        }
    }
}

// MARK: - AppDelegate

import UIKit

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        _ = SessionManager.shared
        _ = MeshApiService.shared
        return true
    }
}

// MARK: - Main Tab View

struct MainTabView: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    var body: some View {
        TabView {
            DashboardScreen()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Дашборд")
                }

            MarksScreen()
                .tabItem {
                    Image(systemName: "text.badge.star")
                    Text("Оценки")
                }

            ScheduleScreen()
                .tabItem {
                    Image(systemName: "calendar")
                    Text("Расписание")
                }

            HomeworkScreen()
                .tabItem {
                    Image(systemName: "checklist")
                    Text("Домашка")
                }

            SettingsScreen()
                .tabItem {
                    Image(systemName: "gear")
                    Text("Настройки")
                }
        }
        .accentColor(theme.accentColor)
    }
}