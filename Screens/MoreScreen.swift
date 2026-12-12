//
//  MoreScreen.swift
//  MeshExpressive
//
//  Хаб разделов — минималистичный, по референсу.
//

import SwiftUI

struct MoreScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    @State private var showAbout = false

    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    TopBar(title: "Ещё", showAC: false)

                    // Профиль
                    MeshCard(padding: 20, cornerRadius: 24) {
                        HStack(spacing: 14) {
                            AvatarView(initials: session.profile.initials, size: 56)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(session.profile.shortName)
                                    .font(.pixel(19, .bold))
                                    .foregroundColor(.white)
                                Text("\(session.profile.className) · \(session.profile.school)")
                                    .font(.pixel(12))
                                    .foregroundColor(theme.onSurfaceVariant)
                                HStack(spacing: 6) {
                                    Image(systemName: session.isDemo ? "flask.fill" : "checkmark.seal.fill")
                                        .font(.pixel(10))
                                        .foregroundColor(theme.primary)
                                    Text(session.isDemo ? "Демо-режим" : "Аккаунт МЭШ")
                                        .font(.pixel(11, .medium))
                                        .foregroundColor(theme.primary)
                                }
                            }
                            Spacer()
                        }
                    }
                    .padding(.horizontal, 20)

                    // Разделы
                    sectionCard(title: "Учёба", rows: [
                        RowData(icon: "star.fill", title: "Портфолио и экзамены", subtitle: "Достижения, ОГЭ и итоговые оценки", tint: theme.primary),
                        RowData(icon: "book.pages.fill", title: "Электронная тетрадь", subtitle: "Задания и проверка учителем", tint: theme.primary),
                        RowData(icon: "brain.head.profile", title: "Учебные навыки", subtitle: "Soft skills и рекомендации", tint: theme.primary),
                        RowData(icon: "star", title: "Рейтинг успеваемости", subtitle: "Место в классе и динамика", tint: theme.primary)
                    ])

                    sectionCard(title: "Школа", rows: [
                        RowData(icon: "fork.knife", title: "Питание «Москвёнок»", subtitle: "Баланс, меню и пополнение", tint: theme.primary),
                        RowData(icon: "creditcard.fill", title: "Карта «Москвёнок»", subtitle: "Проходы и история операций", tint: theme.primary),
                        RowData(icon: "checkmark.circle.fill", title: "Посещаемость и ЕМИАС", subtitle: "Пропуски и опоздания", tint: theme.primary),
                        RowData(icon: "person.3.fill", title: "Мой класс", subtitle: "Одноклассники и статусы", tint: theme.primary),
                        RowData(icon: "figure.run", title: "Кружки и секции", subtitle: "Дополнительное образование", tint: theme.primary),
                        RowData(icon: "bell.badge.fill", title: "Лента событий", subtitle: "Мероприятия школы и города", tint: theme.primary)
                    ])

                    sectionCard(title: "Награды", rows: [
                        RowData(icon: "gift.fill", title: "Подарки и звёзды", subtitle: "\(DemoData.stars) звёзд на счету", tint: theme.primary)
                    ])

                    sectionCard(title: "Система", rows: [
                        RowData(icon: "gearshape.fill", title: "Настройки", subtitle: "Тема, уведомления, аккаунт", tint: theme.primary),
                        RowData(icon: "info.circle.fill", title: "О приложении", subtitle: "Версия 2.9.7 (iOS)", tint: theme.primary)
                    ])

                    Text("Дневник МЭШ · iOS-порт\nПроверка обновлений отключена")
                        .font(.pixel(11))
                        .foregroundColor(theme.onSurfaceMuted)
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                        .padding(.bottom, 100)
                }
            }

            VStack {
                Spacer()
                BottomNavBar() { _ in }
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }

    // MARK: - Раздел со строками

    func sectionCard(title: String, rows: [RowData]) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader(title: title)
                .padding(.horizontal, 20)
                .padding(.top, rows.isEmpty ? 0 : 24)
                .padding(.bottom, 8)
            VStack(spacing: 0) {
                ForEach(rows, id: \.id) { row in
                    Button(action: {}) {
                        HStack(spacing: 14) {
                            Image(systemName: row.icon)
                                .font(.pixel(17, .semibold))
                                .foregroundColor(row.tint)
                                .frame(width: 42, height: 42)
                                .background(row.tint.opacity(0.12))
                                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                            VStack(alignment: .leading, spacing: 2) {
                                Text(row.title)
                                    .font(.pixel(16, .semibold))
                                    .foregroundColor(.white)
                                if let subtitle = row.subtitle {
                                    Text(subtitle)
                                        .font(.pixel(13))
                                        .foregroundColor(theme.onSurfaceVariant)
                                }
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.pixel(13))
                                .foregroundColor(theme.onSurfaceMuted)
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 14)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    if row.id != rows.last?.id {
                        DividerLine()
                            .padding(.init(top: 0, leading: 84, bottom: 0, trailing: 0))
                    }
                }
            }
            .background(Color(hex: 0x1C1C1C))
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .padding(.horizontal, 20)
        }
    }
}

// MARK: - Данные раздела

struct RowData: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let subtitle: String?
    let tint: Color
}

// MARK: - О приложении

struct AboutScreen: View {
    @EnvironmentObject var theme: AppTheme

    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    TopBar(title: "О приложении", showAC: false)
                    MeshCard(padding: 20, cornerRadius: 24) {
                        VStack(spacing: 16) {
                            aboutRow("Версия", "2.9.7")
                            aboutRow("Сборка", "44 (iOS)")
                            aboutRow("Платформа", "iOS 15.0+")
                            aboutRow("Проверка обновлений", "Отключена")
                            aboutRow("Разработчик", "mesh_expressive iOS-порт")
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 100)
                }
            }
            VStack { Spacer(); BottomNavBar() { _ in } }
            .ignoresSafeArea(edges: .bottom)
        }
    }

    func aboutRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .font(.pixel(15))
                .foregroundColor(theme.onSurfaceVariant)
            Spacer()
            Text(value)
                .font(.pixel(15, .medium))
                .foregroundColor(.white)
        }
        .padding(.vertical, 10)
        .contentShape(Rectangle())
    }
}
