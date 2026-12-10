//
//  ScheduleScreen.swift
//  MeshExpressive
//

import SwiftUI

struct ScheduleScreen: View {
    @EnvironmentObject var theme: AppTheme
    @StateObject private var api = MeshApiService.shared

    @State private var schedule: [ScheduleDay] = []
    @State private var selectedDay: Int = Calendar.current.component(.weekday, from: Date())
    @State private var isLoading = true

    var body: some View {
        NavigationView {
            ZStack {
                theme.surface.ignoresSafeArea()
                if isLoading {
                    ProgressView("Загрузка расписания...")
                } else {
                    VStack(spacing: 0) {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(1...7, id: \.self) { day in
                                    DayButton(
                                        day: day,
                                        isSelected: selectedDay == day,
                                        onTap: { selectedDay = day }
                                    )
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                        .padding(.top, 10)
                        Divider()
                        if let daySchedule = schedule.first(where: { $0.id == selectedDay }) {
                            List(daySchedule.lessons) { lesson in
                                LessonRow(lesson: lesson, theme: theme)
                            }
                            .listStyle(InsetGroupedListStyle())
                        } else {
                            EmptyStateView(
                                icon: "calendar",
                                text: "Занятий нет"
                            )
                            .padding(.top, 60)
                        }
                    }
                    .refreshable {
                        await loadSchedule()
                    }
                }
            }
            .navigationTitle("Расписание")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await loadSchedule()
            }
        }
    }

    private func loadSchedule() async {
        isLoading = true
        do {
            schedule = try await api.fetchSchedule()
        } catch {}
        isLoading = false
    }
}

struct DayButton: View {
    let day: Int
    let isSelected: Bool
    let onTap: () -> Void

    private var dayName: String {
        switch day {
        case 1: return "Вс"
        case 2: return "Пн"
        case 3: return "Вт"
        case 4: return "Ср"
        case 5: return "Чт"
        case 6: return "Пт"
        case 7: return "Сб"
        default: return ""
        }
    }

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 4) {
                Text(dayName)
                    .font(.system(size: 14, weight: .semibold))
                Text("(day)")
                    .font(.system(size: 12, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : Color("MeshOnSurfaceVariant"))
            .frame(width: 56, height: 64)
            .background(isSelected ? Color("MeshPrimary") : Color("MeshSurfaceContainer"))
            .clipShape(SmallPillShape())
        }
    }
}

struct LessonRow: View {
    let lesson: ScheduleLesson
    let theme: AppTheme

    var body: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 2) {
                Text("(lesson.timeStart) — (lesson.timeEnd)")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            .frame(width: 110, alignment: .leading)
            VStack(alignment: .leading, spacing: 2) {
                Text(lesson.subjectName)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(theme.onSurface)
                Text(lesson.teacherName)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            Spacer()
            if let room = lesson.room {
                Text(room)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(theme.primary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(theme.primaryContainer.opacity(0.3))
                    .clipShape(SmallPillShape())
            }
        }
        .padding(.vertical, 6)
    }
}