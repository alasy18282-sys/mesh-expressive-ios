//
//  DashboardScreen.swift
//  MeshExpressive
//
//  Главный экран (минималистичный, по референсу).
//

import SwiftUI

struct DashboardScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    TopBar(title: "Главная", showAC: false)

                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Добро пожаловать, \(session.profile.shortName)")
                                .font(.pixel(22, .bold))
                                .foregroundColor(.white)
                            Spacer()
                            Image(systemName: "bell")
                                .font(.pixel(18))
                                .foregroundColor(theme.onSurfaceVariant)
                        }
                        .padding(.horizontal, 20)

                        // Средний балл
                        MeshCard(padding: 20, cornerRadius: 24) {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text("Средний балл")
                                        .font(.pixel(14, .medium))
                                        .foregroundColor(theme.onSurfaceVariant)
                                    Spacer()
                                    Text("4.67")
                                        .font(.pixel(32, .bold))
                                        .foregroundColor(.white)
                                }
                                Text("1 четверть · 6 предметов")
                                    .font(.pixel(13))
                                    .foregroundColor(theme.onSurfaceVariant)
                            }
                        }
                        .padding(.horizontal, 20)

                        // Быстрые действия
                        SectionHeader(title: "Быстрый доступ")
                            .padding(.horizontal, 20)
                            .padding(.top, 8)

                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 12),
                            GridItem(.flexible(), spacing: 12)
                        ], spacing: 12) {
                            QuickTile(icon: "calendar", title: "Расписание", color: theme.primary)
                            QuickTile(icon: "list.bullet", title: "Задания", color: theme.primary)
                            QuickTile(icon: "star", title: "Оценки", color: theme.success)
                            QuickTile(icon: "fork.knife", title: "Питание", color: theme.primary)
                        }
                        .padding(.horizontal, 20)

                        // Предстоящие уроки
                        SectionHeader(title: "Сегодня в школе", subtitle: "\(DemoData.todayLessons.count) уроков")
                            .padding(.horizontal, 20)
                            .padding(.top, 16)

                        VStack(spacing: 10) {
                            ForEach(Array(DemoData.todayLessons.prefix(3).enumerated()), id: \.element.id) { _, lesson in
                                TodayLessonRow(lesson: lesson)
                                    .padding(.horizontal, 20)
                            }
                        }
                        .padding(.top, 6)
                        .padding(.bottom, 100)
                    }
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

// MARK: - Быстрая плитка

struct QuickTile: View {
    let icon: String
    let title: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .font(.pixel(20))
                .foregroundColor(color)
                .frame(width: 44, height: 44)
                .background(color.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            Text(title)
                .font(.pixel(15, .semibold))
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color(hex: 0x1C1C1C))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

// MARK: - Урок на сегодня

struct TodayLessonRow: View {
    @EnvironmentObject var theme: AppTheme
    let lesson: Lesson

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color(hex: 0x333333))
                    .frame(width: 32, height: 32)
                Text("\(lesson.number)")
                    .font(.pixel(15, .bold))
                    .foregroundColor(.white)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(lesson.subject)
                    .font(.pixel(16, .semibold))
                    .foregroundColor(.white)
                Text("\(lesson.startTime) · \(lesson.room)")
                    .font(.pixel(13))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            Spacer()
        }
        .padding(14)
        .background(Color(hex: 0x1C1C1C))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
