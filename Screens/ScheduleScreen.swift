//
//  ScheduleScreen.swift
//  MeshExpressive
//
//  Расписание уроков — порт ScheduleScreen.kt.
//

import SwiftUI

struct ScheduleScreen: View {
    @EnvironmentObject var theme: AppTheme

    @State private var selectedDay = 0
    @State private var hideExtra = false
    @State private var selectedLesson: Lesson?

    private var days: [ScheduleDay] { DemoData.weekSchedule() }

    private var currentDay: ScheduleDay {
        days[min(selectedDay, days.count - 1)]
    }

    private var lessons: [Lesson] {
        hideExtra ? currentDay.lessons.filter { !$0.isExtra } : currentDay.lessons
    }

    var body: some View {
        ZStack(alignment: .top) {
            theme.surface.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        daySelector

                        HStack(spacing: 8) {
                            Image(systemName: "clock.fill")
                                .font(.mesh(12))
                                .foregroundColor(theme.primary)
                            Text("\(lessons.count) уроков · \(lessons.first?.startTime ?? "—")–\(lessons.last?.endTime ?? "—")")
                                .font(.mesh(13, .medium))
                                .foregroundColor(theme.onSurfaceVariant)
                            Spacer()
                            Toggle(isOn: $hideExtra) {
                                Text("Без кружков")
                                    .font(.mesh(12, .medium))
                                    .foregroundColor(theme.onSurfaceVariant)
                            }
                            .labelsHidden()
                            .toggleStyle(SwitchToggleStyle(tint: theme.primary))
                            .scaleEffect(0.8)
                        }
                        .padding(.horizontal, 20)

                        if lessons.isEmpty {
                            EmptyStateView(icon: "calendar.badge.exclamationmark",
                                           title: "Уроков нет",
                                           message: "На этот день расписание не опубликовано")
                                .padding(.horizontal, 16)
                        } else {
                            VStack(spacing: 12) {
                                ForEach(lessons) { lesson in
                                    lessonCard(lesson)
                                }
                            }
                            .padding(.horizontal, 16)
                        }

                        Spacer(minLength: 20)
                    }
                    .padding(.top, 8)
                }
            }
        }
        .sheet(item: $selectedLesson) { lesson in
            LessonDetailView(lesson: lesson)
                .environmentObject(theme)
        }
    }

    // MARK: - Шапка

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Расписание")
                    .font(.mesh(28, .bold, rounded: true))
                    .foregroundColor(theme.onSurface)
                Text("2-я четверть · 2026/2027")
                    .font(.mesh(13))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            Spacer()
            IconCircleButton(icon: "arrow.triangle.2.circlepath", size: 42) {}
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 10)
    }

    // MARK: - Выбор дня

    private var daySelector: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(Array(days.enumerated()), id: \.element.id) { index, day in
                    Button(action: { selectedDay = index }) {
                        VStack(spacing: 4) {
                            Text(weekdayShort(day.date))
                                .font(.mesh(11, .medium))
                                .foregroundColor(selectedDay == index ? theme.onPrimary.opacity(0.85) : theme.onSurfaceVariant)
                            Text(dayNumber(day.date))
                                .font(.mesh(18, .bold, rounded: true))
                                .foregroundColor(selectedDay == index ? theme.onPrimary : theme.onSurface)
                        }
                        .frame(width: 52, height: 62)
                        .background(selectedDay == index ? theme.primary : theme.surfaceContainerHigh)
                        .clipShape(ExpressiveCardShape(radius: 18))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private func lessonCard(_ lesson: Lesson) -> some View {
        Button(action: { selectedLesson = lesson }) {
            HStack(alignment: .top, spacing: 14) {
                VStack(spacing: 4) {
                    Text("\(lesson.number)")
                        .font(.mesh(16, .bold, rounded: true))
                        .foregroundColor(.white)
                        .frame(width: 36, height: 36)
                        .background(DemoData.tint(lesson.tintIndex, theme))
                        .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
                    Text(lesson.startTime)
                        .font(.mesh(10, .semibold))
                        .foregroundColor(theme.onSurfaceVariant)
                    Text(lesson.endTime)
                        .font(.mesh(10))
                        .foregroundColor(theme.outline)
                }

                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 8) {
                        Text(lesson.isReplaced ? (lesson.replacement ?? lesson.subject) : lesson.subject)
                            .font(.mesh(16, .semibold))
                            .foregroundColor(lesson.isCancelled ? theme.onSurfaceVariant : theme.onSurface)
                            .strikethrough(lesson.isCancelled)
                            .lineLimit(1)
                        if lesson.isExtra {
                            Text("кружок")
                                .font(.mesh(10, .semibold))
                                .foregroundColor(theme.tertiary)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2)
                                .background(theme.tertiaryContainer)
                                .clipShape(PillShape())
                        }
                        if lesson.isReplaced {
                            Text("замена")
                                .font(.mesh(10, .semibold))
                                .foregroundColor(theme.warning)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2)
                                .background(theme.warningContainer)
                                .clipShape(PillShape())
                        }
                        if lesson.isCancelled {
                            Text("отменён")
                                .font(.mesh(10, .semibold))
                                .foregroundColor(theme.error)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2)
                                .background(theme.errorContainer)
                                .clipShape(PillShape())
                        }
                        Spacer(minLength: 0)
                    }

                    HStack(spacing: 12) {
                        Label(lesson.room, systemImage: "door.left.hand.open")
                        Label(lesson.teacher, systemImage: "person.fill")
                    }
                    .font(.mesh(12))
                    .foregroundColor(theme.onSurfaceVariant)
                    .lineLimit(1)

                    if let homework = lesson.homework {
                        HStack(spacing: 5) {
                            Image(systemName: "pencil.and.list.clipboard")
                                .font(.mesh(10))
                            Text(homework)
                                .font(.mesh(11, .medium))
                                .lineLimit(1)
                        }
                        .foregroundColor(theme.primary)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(theme.primaryContainer.opacity(0.55))
                        .clipShape(SmallPillShape())
                    }
                }

                Image(systemName: "chevron.right")
                    .font(.mesh(12, .semibold))
                    .foregroundColor(theme.outline)
                    .padding(.top, 6)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(theme.surfaceContainerLow)
            .clipShape(ExpressiveCardShape(radius: 22))
            .opacity(lesson.isCancelled ? 0.65 : 1)
        }
        .buttonStyle(.plain)
    }

    private func weekdayShort(_ date: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "EE"
        return f.string(from: date).capitalized
    }

    private func dayNumber(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "d"
        return f.string(from: date)
    }
}

// MARK: - Детали урока

struct LessonDetailView: View {
    @EnvironmentObject var theme: AppTheme
    @Environment(\.presentationMode) var presentationMode
    let lesson: Lesson

    var body: some View {
        ZStack(alignment: .top) {
            theme.surface.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    IconCircleButton(icon: "xmark", size: 40) {
                        presentationMode.wrappedValue.dismiss()
                    }
                    Spacer()
                    Text("Урок \(lesson.number)")
                        .font(.mesh(17, .semibold, rounded: true))
                        .foregroundColor(theme.onSurface)
                    Spacer()
                    Color.clear.frame(width: 40, height: 40)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        VStack(spacing: 10) {
                            Image(systemName: "book.closed.fill")
                                .font(.mesh(30, .semibold))
                                .foregroundColor(.white)
                                .frame(width: 72, height: 72)
                                .background(DemoData.tint(lesson.tintIndex, theme))
                                .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                            Text(lesson.subject)
                                .font(.mesh(24, .bold, rounded: true))
                                .foregroundColor(theme.onSurface)
                            Text("\(lesson.startTime) – \(lesson.endTime)")
                                .font(.mesh(14, .medium))
                                .foregroundColor(theme.onSurfaceVariant)
                        }
                        .padding(.top, 8)

                        MeshCard {
                            VStack(spacing: 14) {
                                detailRow(icon: "door.left.hand.open", title: "Кабинет", value: lesson.room, tint: theme.primary)
                                DividerLine()
                                detailRow(icon: "person.fill", title: "Преподаватель", value: lesson.teacher, tint: theme.info)
                                DividerLine()
                                detailRow(icon: "clock.fill", title: "Время", value: "\(lesson.startTime) – \(lesson.endTime)", tint: theme.tertiary)
                                if let homework = lesson.homework {
                                    DividerLine()
                                    detailRow(icon: "pencil.and.list.clipboard", title: "Домашнее задание", value: homework, tint: theme.success)
                                }
                            }
                        }

                        if lesson.isCancelled {
                            MeshCard(background: theme.errorContainer) {
                                HStack(spacing: 10) {
                                    Image(systemName: "exclamationmark.triangle.fill")
                                        .foregroundColor(theme.error)
                                    Text("Урок отменён")
                                        .font(.mesh(14, .semibold))
                                        .foregroundColor(theme.onErrorContainer)
                                }
                            }
                        }

                        Spacer(minLength: 20)
                    }
                    .padding(.horizontal, 16)
                }
            }
        }
    }

    private func detailRow(icon: String, title: String, value: String, tint: Color) -> some View {
        HStack(spacing: 12) {
            IconTile(icon: icon, tint: tint, size: 40)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.mesh(11, .medium))
                    .foregroundColor(theme.onSurfaceVariant)
                Text(value)
                    .font(.mesh(14, .semibold))
                    .foregroundColor(theme.onSurface)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
        }
    }
}
