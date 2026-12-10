//
//  MoreScreen.swift
//  MeshExpressive
//
//  Хаб разделов — порт бокового меню MainActivity.kt.
//

import SwiftUI

struct MoreScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    @State private var showAbout = false

    var body: some View {
        ZStack(alignment: .top) {
            theme.surface.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    profileCard

                    quickGrid

                    sectionCard(title: "Учёба", rows: [
                        RowData(icon: "chart.bar.doc.horizontal.fill", title: "Портфолио и экзамены",
                                subtitle: "Достижения, ОГЭ и итоговые оценки", tint: theme.tertiary,
                                destination: AnyView(PortfolioScreen().navigationBarHidden(true))),
                        RowData(icon: "book.pages.fill", title: "Электронная тетрадь",
                                subtitle: "Задания и проверка учителем", tint: theme.info,
                                destination: AnyView(WorkbookScreen().navigationBarHidden(true))),
                        RowData(icon: "brain.head.profile", title: "Учебные навыки",
                                subtitle: "Soft skills и рекомендации", tint: theme.primary,
                                destination: AnyView(SoftSkillsScreen().navigationBarHidden(true))),
                        RowData(icon: "trophy.fill", title: "Рейтинг успеваемости",
                                subtitle: "Место в классе и динамика", tint: theme.gold,
                                destination: AnyView(RatingScreen().navigationBarHidden(true)))
                    ])

                    sectionCard(title: "Школа", rows: [
                        RowData(icon: "fork.knife", title: "Питание «Москвёнок»",
                                subtitle: "Баланс, меню и пополнение", tint: theme.success,
                                destination: AnyView(MealsScreen().navigationBarHidden(true))),
                        RowData(icon: "creditcard.fill", title: "Карта «Москвёнок»",
                                subtitle: "Проходы и история операций", tint: theme.moskvenok,
                                destination: AnyView(MoskvenokScreen().navigationBarHidden(true))),
                        RowData(icon: "checkmark.circle.fill", title: "Посещаемость и ЕМИАС",
                                subtitle: "Пропуски и опоздания", tint: theme.warning,
                                destination: AnyView(AttendanceScreen().navigationBarHidden(true))),
                        RowData(icon: "person.3.fill", title: "Мой класс",
                                subtitle: "Одноклассники и статусы", tint: theme.secondary,
                                destination: AnyView(ClassmatesScreen().navigationBarHidden(true))),
                        RowData(icon: "figure.run", title: "Кружки и секции",
                                subtitle: "Дополнительное образование", tint: theme.tertiary,
                                destination: AnyView(CirclesScreen().navigationBarHidden(true))),
                        RowData(icon: "bell.badge.fill", title: "Лента событий",
                                subtitle: "Мероприятия школы и города", tint: theme.error,
                                destination: AnyView(EventsScreen().navigationBarHidden(true)))
                    ])

                    sectionCard(title: "Награды", rows: [
                        RowData(icon: "gift.fill", title: "Подарки и звёзды",
                                subtitle: "\(DemoData.stars) звёзд на счету", tint: theme.gold,
                                destination: AnyView(GiftsScreen().navigationBarHidden(true)))
                    ])

                    sectionCard(title: "Система", rows: [
                        RowData(icon: "gearshape.fill", title: "Настройки",
                                subtitle: "Тема, уведомления, аккаунт", tint: theme.onSurfaceVariant,
                                destination: AnyView(SettingsScreen().navigationBarHidden(true))),
                        RowData(icon: "info.circle.fill", title: "О приложении",
                                subtitle: "Версия 2.9.7 (iOS)", tint: theme.primary,
                                destination: AnyView(AboutScreen().navigationBarHidden(true)))
                    ])

                    Text("Дневник МЭШ · iOS-порт\nПроверка обновлений отключена")
                        .font(.mesh(11))
                        .foregroundColor(theme.outline)
                        .multilineTextAlignment(.center)
                        .padding(.top, 4)
                        .padding(.bottom, 20)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
            }
        }
    }

    // MARK: - Профиль

    private var profileCard: some View {
        VStack(spacing: 14) {
            HStack(spacing: 14) {
                AvatarView(initials: session.profile.initials, size: 60)

                VStack(alignment: .leading, spacing: 4) {
                    Text(session.profile.shortName)
                        .font(.mesh(19, .bold, rounded: true))
                        .foregroundColor(theme.onSurface)
                        .lineLimit(1)
                    Text("\(session.profile.className) · \(session.profile.school)")
                        .font(.mesh(12))
                        .foregroundColor(theme.onSurfaceVariant)
                        .lineLimit(1)
                    HStack(spacing: 5) {
                        Image(systemName: session.isDemo ? "flask.fill" : "checkmark.seal.fill")
                            .font(.mesh(10))
                        Text(session.isDemo ? "Демо-режим" : "Аккаунт МЭШ")
                            .font(.mesh(11, .semibold))
                    }
                    .foregroundColor(session.isDemo ? theme.warning : theme.success)
                }
                Spacer()
            }

            HStack(spacing: 0) {
                profileStat(value: String(format: "%.2f", DemoData.gpa).replacingOccurrences(of: ".", with: ","), caption: "средний балл")
                DividerLine().frame(width: 1, height: 34)
                profileStat(value: "\(DemoData.stars)", caption: "звёзд")
                DividerLine().frame(width: 1, height: 34)
                profileStat(value: "\(DemoData.rating.first { $0.isMe }?.place ?? 3)", caption: "место в классе")
            }
        }
        .padding(18)
        .background(
            LinearGradient(colors: [theme.primaryContainer, theme.surfaceContainerLow],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(ExpressiveCardShape(radius: 28))
    }

    private func profileStat(value: String, caption: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.mesh(18, .bold, rounded: true))
                .foregroundColor(theme.onPrimaryContainer)
            Text(caption)
                .font(.mesh(10))
                .foregroundColor(theme.onSurfaceVariant)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Быстрые действия

    private var quickGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10),
                            GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
            NavigationLink(destination: MarksScreen().navigationBarHidden(true)) {
                quickTile(icon: "star.fill", title: "Оценки", tint: theme.gold)
            }
            .buttonStyle(.plain)

            NavigationLink(destination: ScheduleScreen().navigationBarHidden(true)) {
                quickTile(icon: "calendar", title: "Расписание", tint: theme.info)
            }
            .buttonStyle(.plain)

            NavigationLink(destination: HomeworkScreen().navigationBarHidden(true)) {
                quickTile(icon: "checklist", title: "Задания", tint: theme.success)
            }
            .buttonStyle(.plain)

            NavigationLink(destination: EventsScreen().navigationBarHidden(true)) {
                quickTile(icon: "bell.fill", title: "События", tint: theme.tertiary)
            }
            .buttonStyle(.plain)
        }
    }

    private func quickTile(icon: String, title: String, tint: Color) -> some View {
        VStack(spacing: 8) {
            IconTile(icon: icon, tint: tint, size: 44)
            Text(title)
                .font(.mesh(11, .semibold))
                .foregroundColor(theme.onSurface)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(theme.surfaceContainerLow)
        .clipShape(ExpressiveCardShape(radius: 18))
    }

    // MARK: - Секции

    private func sectionCard(title: String, rows: [RowData]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.mesh(15, .bold, rounded: true))
                .foregroundColor(theme.onSurfaceVariant)
                .padding(.leading, 4)

            MeshCard(padding: 8) {
                VStack(spacing: 0) {
                    ForEach(Array(rows.enumerated()), id: \.element.id) { index, row in
                        NavigationLink(destination: row.destination) {
                            ListRow(icon: row.icon, title: row.title, subtitle: row.subtitle,
                                    tint: row.tint, showChevron: true, action: nil)
                        }
                        .buttonStyle(.plain)

                        if index < rows.count - 1 {
                            DividerLine().padding(.leading, 56)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Модель строки

struct RowData: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let subtitle: String
    let tint: Color
    let destination: AnyView
}

// MARK: - О приложении

struct AboutScreen: View {
    @EnvironmentObject var theme: AppTheme

    var body: some View {
        ScreenScaffold(title: "О приложении", subtitle: "Дневник МЭШ для iOS", showBack: true) {
            VStack(spacing: 16) {
                VStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(theme.primary)
                            .frame(width: 84, height: 84)
                        Image(systemName: "book.closed.fill")
                            .font(.mesh(36, .semibold))
                            .foregroundColor(.white)
                    }
                    Text("Дневник МЭШ")
                        .font(.mesh(24, .bold, rounded: true))
                        .foregroundColor(theme.onSurface)
                    Text("Версия 2.9.7 · сборка 43")
                        .font(.mesh(13))
                        .foregroundColor(theme.onSurfaceVariant)
                }
                .padding(.vertical, 8)

                MeshCard {
                    VStack(spacing: 14) {
                        aboutRow("Приложение", "Дневник МЭШ (iOS)")
                        DividerLine()
                        aboutRow("Bundle ID", "ru.mesh.expressive.ios")
                        DividerLine()
                        aboutRow("Источник", "mesh_expressive 2.9.7")
                        DividerLine()
                        aboutRow("Обновления", "Проверка отключена")
                        DividerLine()
                        aboutRow("Подпись", "iLoader / SideLoadly")
                    }
                }

                Text("Неофициальный клиент. Не связан с ДИТ Москвы.\nДанные используются только для отображения дневника.")
                    .font(.mesh(11))
                    .foregroundColor(theme.onSurfaceVariant)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
            }
        }
    }

    private func aboutRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .font(.mesh(13))
                .foregroundColor(theme.onSurfaceVariant)
            Spacer()
            Text(value)
                .font(.mesh(13, .semibold))
                .foregroundColor(theme.onSurface)
                .multilineTextAlignment(.trailing)
        }
    }
}
