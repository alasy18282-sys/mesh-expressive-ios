//
//  DashboardScreen.swift
//  MeshExpressive
//
//  Главный экран — порт DashboardScreen.kt.
//

import SwiftUI

struct DashboardScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    @State private var gpaScope = 0
    @State private var doneHomework: Set<String> = ["h1", "h5"]

    private let scopes = ["Год", "Четверть", "Месяц"]

    private var upcomingHomework: [Homework] {
        DemoData.homework.filter { !doneHomework.contains($0.id) }.prefix(3).map { $0 }
    }

    var body: some View {
        ZStack(alignment: .top) {
            theme.surface.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    header
                    VStack(spacing: 20) {
                        gpaCard
                        statsGrid
                        todaySection
                        homeworkSection
                        marksSection
                        Spacer(minLength: 20)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, -34)
                }
            }
        }
    }

    // MARK: - Шапка

    private var header: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [theme.primary, theme.secondary],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 250)
            .overlay(
                Circle()
                    .fill(Color.white.opacity(0.07))
                    .frame(width: 220, height: 220)
                    .offset(x: 120, y: -40),
                alignment: .topTrailing
            )

            VStack(alignment: .leading, spacing: 18) {
                HStack(spacing: 12) {
                    AvatarView(initials: session.profile.initials, size: 48)
                        .overlay(Circle().stroke(Color.white.opacity(0.6), lineWidth: 2))

                    VStack(alignment: .leading, spacing: 2) {
                        Text(greeting)
                            .font(.mesh(13, .medium))
                            .foregroundColor(.white.opacity(0.85))
                        Text(session.profile.shortName)
                            .font(.mesh(19, .bold, rounded: true))
                            .foregroundColor(.white)
                            .lineLimit(1)
                    }

                    Spacer()

                    NavigationLink(destination: EventsScreen().navigationBarHidden(true)) {
                        Image(systemName: "bell.fill")
                            .font(.mesh(17, .semibold))
                            .foregroundColor(.white)
                            .frame(width: 42, height: 42)
                            .background(Color.white.opacity(0.18))
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                }

                HStack(spacing: 6) {
                    Image(systemName: "building.columns.fill")
                        .font(.mesh(12))
                    Text("\(session.profile.className) · \(session.profile.school)")
                        .font(.mesh(13, .medium))
                        .lineLimit(1)
                }
                .foregroundColor(.white.opacity(0.9))

                HStack(spacing: 8) {
                    infoPill(icon: "calendar", text: dateText)
                    infoPill(icon: "fork.knife", text: "Питание оплачено")
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 54)
        }
    }

    private func infoPill(icon: String, text: String) -> some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.mesh(11, .semibold))
            Text(text)
                .font(.mesh(11, .medium))
                .lineLimit(1)
        }
        .foregroundColor(.white)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(Color.white.opacity(0.16))
        .clipShape(PillShape())
    }

    // MARK: - Средний балл

    private var gpaCard: some View {
        MeshCard(padding: 18, background: theme.surfaceContainerLowest) {
            VStack(spacing: 16) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Средний балл")
                            .font(.mesh(13, .medium))
                            .foregroundColor(theme.onSurfaceVariant)
                        HStack(alignment: .firstTextBaseline, spacing: 6) {
                            Text(String(format: "%.2f", DemoData.gpa).replacingOccurrences(of: ".", with: ","))
                                .font(.mesh(42, .bold, rounded: true))
                                .foregroundColor(theme.primary)
                            Text("из 5,00")
                                .font(.mesh(13, .medium))
                                .foregroundColor(theme.onSurfaceVariant)
                        }
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 6) {
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .font(.mesh(11))
                                .foregroundColor(theme.gold)
                            Text("Отличная динамика")
                                .font(.mesh(11, .semibold))
                                .foregroundColor(theme.success)
                        }
                        Text("+0,14 за месяц")
                            .font(.mesh(11))
                            .foregroundColor(theme.onSurfaceVariant)
                    }
                }

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(theme.surfaceContainerHighest)
                        Capsule()
                            .fill(
                                LinearGradient(colors: [theme.primary, theme.tertiary],
                                               startPoint: .leading, endPoint: .trailing)
                            )
                            .frame(width: geo.size.width * CGFloat(DemoData.gpa / 5.0))
                    }
                }
                .frame(height: 10)

                HStack(spacing: 8) {
                    ForEach(0..<scopes.count, id: \.self) { index in
                        MeshChip(
                            title: scopes[index],
                            selected: gpaScope == index,
                            action: { gpaScope = index }
                        )
                    }
                    Spacer()
                    NavigationLink(destination: MarksScreen().navigationBarHidden(true)) {
                        HStack(spacing: 4) {
                            Text("Подробнее")
                                .font(.mesh(13, .semibold))
                            Image(systemName: "chevron.right")
                                .font(.mesh(11, .bold))
                        }
                        .foregroundColor(theme.primary)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .shadow(color: theme.primary.opacity(0.10), radius: 16, x: 0, y: 8)
    }

    // MARK: - Статистика

    private var statsGrid: some View {
        VStack(spacing: 14) {
            SectionHeader(title: "Моя учёба", subtitle: "Ключевые показатели за четверть")

            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                StatTile(icon: "star.fill", value: "\(DemoData.totalMarks)", caption: "Оценок получено", tint: theme.gold)
                StatTile(icon: "checklist", value: "\(DemoData.doneHomework)/\(DemoData.totalHomework)",
                         caption: "Домашних заданий", tint: theme.success)
                StatTile(icon: "person.badge.clock.fill", value: "97%", caption: "Посещаемость", tint: theme.info)
                StatTile(icon: "creditcard.fill", value: "845 ₽", caption: "Баланс «Москвёнок»", tint: theme.moskvenok)
            }
        }
    }

    // MARK: - Расписание на сегодня

    private var todaySection: some View {
        VStack(spacing: 12) {
            NavigationLink(destination: ScheduleScreen().navigationBarHidden(true)) {
                HStack {
                    SectionHeader(title: "Сегодня в школе", subtitle: "\(DemoData.todayLessons.count) уроков · 8:30–15:30")
                    Image(systemName: "chevron.right")
                        .font(.mesh(13, .semibold))
                        .foregroundColor(theme.outline)
                }
            }
            .buttonStyle(.plain)

            MeshCard(padding: 8) {
                VStack(spacing: 0) {
                    ForEach(Array(DemoData.todayLessons.prefix(4).enumerated()), id: \.element.id) { index, lesson in
                        lessonRow(lesson, isLast: index == 3)
                    }
                }
            }
        }
    }

    private func lessonRow(_ lesson: Lesson, isLast: Bool) -> some View {
        HStack(spacing: 12) {
            VStack(spacing: 2) {
                Text("\(lesson.number)")
                    .font(.mesh(13, .bold, rounded: true))
                    .foregroundColor(.white)
                    .frame(width: 28, height: 28)
                    .background(DemoData.tint(lesson.tintIndex, theme))
                    .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                Text(lesson.startTime)
                    .font(.mesh(10, .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            .frame(width: 44)

            VStack(alignment: .leading, spacing: 2) {
                Text(lesson.subject)
                    .font(.mesh(15, .semibold))
                    .foregroundColor(theme.onSurface)
                    .lineLimit(1)
                Text("\(lesson.room) · \(lesson.teacher)")
                    .font(.mesh(12))
                    .foregroundColor(theme.onSurfaceVariant)
                    .lineLimit(1)
            }

            Spacer()

            if lesson.isExtra {
                Text("кружок")
                    .font(.mesh(11, .semibold))
                    .foregroundColor(theme.tertiary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(theme.tertiaryContainer)
                    .clipShape(PillShape())
            } else {
                Text(lesson.endTime)
                    .font(.mesh(12, .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 9)
        .overlay(alignment: .bottom) {
            if !isLast {
                DividerLine()
                    .padding(.leading, 60)
            }
        }
    }

    // MARK: - Домашние задания

    private var homeworkSection: some View {
        VStack(spacing: 12) {
            NavigationLink(destination: HomeworkScreen().navigationBarHidden(true)) {
                HStack {
                    SectionHeader(title: "Домашние задания", subtitle: "Осталось \(upcomingHomework.count) на сегодня")
                    Image(systemName: "chevron.right")
                        .font(.mesh(13, .semibold))
                        .foregroundColor(theme.outline)
                }
            }
            .buttonStyle(.plain)

            ForEach(upcomingHomework) { item in
                HomeworkCard(
                    homework: item,
                    isDone: Binding(
                        get: { doneHomework.contains(item.id) },
                        set: { value in
                            if value { doneHomework.insert(item.id) } else { doneHomework.remove(item.id) }
                        }
                    )
                )
            }
        }
    }

    // MARK: - Последние оценки

    private var marksSection: some View {
        VStack(spacing: 12) {
            SectionHeader(title: "Последние оценки", subtitle: "За последние 7 дней", actionTitle: "Все") {}

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(DemoData.recentMarks.prefix(6)) { mark in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                ScoreBadge(value: mark.value, size: 36)
                                Spacer()
                                Text(mark.date)
                                    .font(.mesh(10, .medium))
                                    .foregroundColor(theme.onSurfaceVariant)
                            }
                            Text(mark.subject)
                                .font(.mesh(14, .semibold))
                                .foregroundColor(theme.onSurface)
                                .lineLimit(1)
                            Text(mark.comment)
                                .font(.mesh(11))
                                .foregroundColor(theme.onSurfaceVariant)
                                .lineLimit(1)
                        }
                        .padding(14)
                        .frame(width: 170, alignment: .leading)
                        .background(theme.surfaceContainerLow)
                        .clipShape(ExpressiveCardShape(radius: 20))
                    }
                }
                .padding(.vertical, 2)
            }
        }
    }

    // MARK: - Вспомогательное

    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Доброе утро,"
        case 12..<18: return "Добрый день,"
        default: return "Добрый вечер,"
        }
    }

    private var dateText: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "d MMMM, EEEE"
        let text = formatter.string(from: Date())
        return text.prefix(1).uppercased() + text.dropFirst()
    }
}

// MARK: - Карточка домашнего задания

struct HomeworkCard: View {
    @EnvironmentObject var theme: AppTheme
    let homework: Homework
    @Binding var isDone: Bool
    var showDescription: Bool = false

    var body: some View {
        MeshCard(padding: 14) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 10) {
                    IconTile(icon: "book.closed.fill", tint: DemoData.tint(homework.tintIndex, theme), size: 40)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(homework.subject)
                            .font(.mesh(12, .semibold))
                            .foregroundColor(DemoData.tint(homework.tintIndex, theme))
                        Text(homework.title)
                            .font(.mesh(15, .semibold))
                            .foregroundColor(theme.onSurface)
                            .lineLimit(2)
                    }

                    Spacer(minLength: 6)

                    Button(action: { isDone.toggle() }) {
                        Image(systemName: isDone ? "checkmark.circle.fill" : "circle")
                            .font(.mesh(24))
                            .foregroundColor(isDone ? theme.success : theme.outlineVariant)
                    }
                    .buttonStyle(.plain)
                }

                if showDescription {
                    Text(homework.description)
                        .font(.mesh(13))
                        .foregroundColor(theme.onSurfaceVariant)
                        .fixedSize(horizontal: false, vertical: true)
                }

                HStack(spacing: 8) {
                    HStack(spacing: 4) {
                        Image(systemName: "clock.fill")
                            .font(.mesh(10))
                        Text(homework.dueDate)
                            .font(.mesh(11, .medium))
                    }
                    .foregroundColor(homework.isUrgent && !isDone ? theme.error : theme.onSurfaceVariant)

                    Spacer()

                    if !homework.attachments.isEmpty {
                        HStack(spacing: 3) {
                            Image(systemName: "paperclip")
                                .font(.mesh(10))
                            Text("\(homework.attachments.count)")
                                .font(.mesh(11, .medium))
                        }
                        .foregroundColor(theme.onSurfaceVariant)
                    }

                    if isDone {
                        Text("Выполнено")
                            .font(.mesh(11, .semibold))
                            .foregroundColor(theme.success)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(theme.successContainer)
                            .clipShape(PillShape())
                    }
                }
            }
        }
    }
}
