//
//  SettingsScreen.swift
//  MeshExpressive
//
//  Экран настроек.
//  Проверка обновлений отключена по протоколу МОРН.
//

import SwiftUI

struct SettingsScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    @State private var selectedTab: String = "GENERAL"

    var body: some View {
        NavigationView {
            ZStack {
                theme.surface.ignoresSafeArea()

                List {
                    Section {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Обновления и синхронизация")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(theme.onSurfaceVariant)
                                .textCase(nil)
                            SettingsActionRow(
                                icon: "arrow.clockwise",
                                title: "Проверка обновлений",
                                subtitle: "Отключена по протоколу станции",
                                accentIcon: true,
                                isEnabled: false,
                                onClick: {}
                            )
                            Toggle("Автосинхронизация данных", isOn: Binding(
                                get: { session.isAutoUpdatesAndCounterEnabled },
                                set: { session.toggleAutoUpdates(enabled: \$0) }
                            ))
                            .disabled(true)
                            .foregroundColor(theme.onSurfaceVariant.opacity(0.5))
                        }
                        .padding(.vertical, 4)
                    } header: {
                        Text("Обновления")
                    }

                    Section {
                        Button(action: session.logout) {
                            HStack {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                    .foregroundColor(theme.error)
                                Text("Выйти из аккаунта")
                                    .foregroundColor(theme.error)
                                Spacer()
                            }
                        }
                    }

                    Section {
                        HStack {
                            Text("Версия")
                            Spacer()
                            Text("2.9.7 (iOS)")
                                .foregroundColor(theme.onSurfaceVariant)
                        }
                        HStack {
                            Text("Статус обновлений")
                            Spacer()
                            Text("Отключено")
                                .foregroundColor(theme.onSurfaceVariant)
                        }
                    }
                }
                .listStyle(InsetGroupedListStyle())
            }
            .navigationTitle("Настройки")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - SettingsActionRow

struct SettingsActionRow: View {
    @EnvironmentObject var theme: AppTheme

    let icon: String
    let title: String
    let subtitle: String
    let accentIcon: Bool
    let isEnabled: Bool
    let onClick: () -> Void

    var body: some View {
        Button(action: onClick) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(accentIcon ? theme.primary : theme.onSurfaceVariant)
                    .frame(width: 28)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(isEnabled ? theme.onSurface : theme.onSurfaceVariant.opacity(0.5))
                    Text(subtitle)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(theme.onSurfaceVariant)
                }
                Spacer()
                if !isEnabled {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 12))
                        .foregroundColor(theme.onSurfaceVariant.opacity(0.5))
                }
            }
            .contentShape(Rectangle())
        }
        .disabled(!isEnabled)
        .padding(.vertical, 4)
    }
}