//
//  SettingsScreen.swift
//  MeshExpressive
//
//  Настройки — порт SettingsScreen.kt.
//

import SwiftUI

struct SettingsScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    @State private var pushOn = true
    @State private var marksOn = true
    @State private var homeworkOn = true
    @State private var eventsOn = false
    @State private var confirmLogout = false

    var body: some View {
        ScreenScaffold(title: "Настройки", subtitle: "Приложение и аккаунт", showBack: true) {
            // Аккаунт
            MeshCard {
                HStack(spacing: 14) {
                    AvatarView(initials: session.profile.initials, size: 52)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(session.profile.shortName)
                            .font(.mesh(16, .semibold))
                            .foregroundColor(theme.onSurface)
                            .lineLimit(1)
                        Text(session.profile.className)
                            .font(.mesh(12))
                            .foregroundColor(theme.onSurfaceVariant)
                        Text(session.isDemo ? "Демо-профиль" : "Учётная запись МЭШ")
                            .font(.mesh(11, .semibold))
                            .foregroundColor(session.isDemo ? theme.warning : theme.success)
                    }
                    Spacer()
                }
            }

            // Внешний вид
            VStack(alignment: .leading, spacing: 8) {
                sectionTitle("Внешний вид")
                MeshCard(padding: 12) {
                    VStack(spacing: 4) {
                        ToggleRow(icon: "moon.fill", title: "Тёмная тема",
                                  subtitle: "Material 3 dark palette",
                                  isOn: $theme.isDark)
                        DividerLine()
                        HStack(spacing: 14) {
                            IconTile(icon: "paintpalette.fill", tint: theme.primary, size: 42)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Акцентный цвет")
                                    .font(.mesh(15, .semibold))
                                    .foregroundColor(theme.onSurface)
                                Text("Material Purple · #6750A4")
                                    .font(.mesh(12))
                                    .foregroundColor(theme.onSurfaceVariant)
                            }
                            Spacer()
                            HStack(spacing: 6) {
                                Circle().fill(theme.primary).frame(width: 20, height: 20)
                                Circle().fill(theme.info).frame(width: 20, height: 20)
                                Circle().fill(theme.tertiary).frame(width: 20, height: 20)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }
            }

            // Уведомления
            VStack(alignment: .leading, spacing: 8) {
                sectionTitle("Уведомления")
                MeshCard(padding: 12) {
                    VStack(spacing: 4) {
                        ToggleRow(icon: "bell.fill", title: "Push-уведомления",
                                  subtitle: "Важные события школы", isOn: $pushOn)
                        DividerLine()
                        ToggleRow(icon: "star.fill", title: "Новые оценки",
                                  subtitle: "Когда выставлена оценка", isOn: $marksOn)
                        DividerLine()
                        ToggleRow(icon: "checklist", title: "Домашние задания",
                                  subtitle: "Напоминания о дедлайнах", isOn: $homeworkOn)
                        DividerLine()
                        ToggleRow(icon: "calendar", title: "События и афиша",
                                  subtitle: "Мероприятия школы", isOn: $eventsOn)
                    }
                }
            }

            // Приложение
            VStack(alignment: .leading, spacing: 8) {
                sectionTitle("Приложение")
                MeshCard(padding: 8) {
                    VStack(spacing: 0) {
                        NavigationLink(destination: AboutScreen().navigationBarHidden(true)) {
                            ListRow(icon: "info.circle.fill", title: "О приложении",
                                    subtitle: "Версия 2.9.7 (iOS)", tint: theme.primary)
                        }
                        .buttonStyle(.plain)
                        DividerLine().padding(.leading, 56)
                        ListRow(icon: "arrow.triangle.2.circlepath", title: "Проверка обновлений",
                                subtitle: "Отключена в этой сборке", trailing: "выкл",
                                tint: theme.success, showChevron: false, action: nil)
                        DividerLine().padding(.leading, 56)
                        ListRow(icon: "lock.shield.fill", title: "Конфиденциальность",
                                subtitle: "Данные не покидают устройство", tint: theme.info,
                                showChevron: false, action: nil)
                    }
                }
            }

            // Выход
            Button(action: { confirmLogout = true }) {
                HStack(spacing: 8) {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                    Text("Выйти из аккаунта")
                        .font(.mesh(16, .semibold, rounded: true))
                }
                .foregroundColor(theme.error)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(theme.errorContainer.opacity(0.6))
                .clipShape(PillShape())
            }
            .buttonStyle(.plain)
            .alert(isPresented: $confirmLogout) {
                Alert(
                    title: Text("Выйти из аккаунта?"),
                    message: Text("Вы вернётесь на экран входа"),
                    primaryButton: .destructive(Text("Выйти")) { session.signOut() },
                    secondaryButton: .cancel(Text("Отмена"))
                )
            }
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.mesh(15, .bold, rounded: true))
            .foregroundColor(theme.onSurfaceVariant)
            .padding(.leading, 4)
    }
}
