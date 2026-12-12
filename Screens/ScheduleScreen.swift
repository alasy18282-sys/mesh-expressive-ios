//
//  ScheduleScreen.swift
//  MeshExpressive
//
//  Расписание (минималистичный, по референсу).
//

import SwiftUI

struct ScheduleScreen: View {
    @EnvironmentObject var theme: AppTheme

    @State private var selectedDay = 2  // индекс выбранного дня (СР 4)

    private let days = [
        ("ПН", 2), ("ВТ", 3), ("СР", 4), ("ЧТ", 5), ("ПТ", 6), ("СБ", 7)
    ]

    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    TopBar(title: "Расписание")

                    // Месяц + стрелки
                    HStack {
                        HStack(spacing: 8) {
                            Image(systemName: "calendar")
                                .font(.pixel(14))
                                .foregroundColor(theme.primary)
                            Text("Ноябрь 2026")
                                .font(.pixel(17, .semibold))
                                .foregroundColor(.white)
                        }
                        Spacer()
                        HStack(spacing: 4) {
                            Button(action: {}) {
                                Image(systemName: "chevron.left")
                                    .font(.pixel(16, .semibold))
                                    .foregroundColor(.white)
                            }
                            .buttonStyle(.plain)
                            Button(action: {}) {
                                Image(systemName: "chevron.right")
                                    .font(.pixel(16, .semibold))
                                    .foregroundColor(.white)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                    // Дни недели (капсулы)
                    HStack(spacing: 10) {
                        ForEach(0..<days.count, id: \.self) { index in
                            DayChip(day: days[index].0, number: days[index].1, selected: selectedDay == index)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 14)

                    // Уроки
                    VStack(spacing: 12) {
                        ForEach(DemoData.todayLessons) { lesson in
                            LessonRow(
                                number: "\(lesson.number)",
                                time: "\(lesson.startTime) – \(lesson.endTime)",
                                room: lesson.room,
                                subject: lesson.subject,
                                homework: lesson.homework,
                                grade: lesson.grade.map { "Оценка: \($0)" }
                            )
                            .padding(.horizontal, 20)
                        }
                    }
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
}
