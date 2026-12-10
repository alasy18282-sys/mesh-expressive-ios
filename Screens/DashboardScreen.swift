//
//  DashboardScreen.swift
//  MeshExpressive
//

import SwiftUI

struct DashboardScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme
    @StateObject private var api = MeshApiService.shared

    @State private var stats: DashboardStats?
    @State private var events: [Event] = []
    @State private var isLoading = true

    var body: some View {
        NavigationView {
            ZStack {
                theme.surface.ignoresSafeArea()
                if isLoading {
                    ProgressView("Загрузка...")
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Добро пожаловать,")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(theme.onSurfaceVariant)
                                Text(session.user?.name ?? "Пользователь")
                                    .font(.system(size: 28, weight: .bold))
                                    .foregroundColor(theme.onSurface)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 20)
                            .padding(.top, 10)
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                                if let stats = stats {
                                    StatCard(
                                        title: "Средний балл",
                                        value: String(format: "%.2f", stats.averageMark),
                                        icon: "text.badge.star",
                                        color: theme.primary
                                    )
                                    StatCard(
                                        title: "Посещаемость",
                                        value: "(Int(stats.attendancePercent))%",
                                        icon: "checkmark.circle",
                                        color: theme.secondary
                                    )
                                    StatCard(
                                        title: "Домашнее задание",
                                        value: "(stats.completedHomework)/(stats.totalHomework)",
                                        icon: "checklist",
                                        color: theme.tertiary
                                    )
                                    StatCard(
                                        title: "События",
                                        value: "(stats.upcomingEvents)",
                                        icon: "calendar",
                                        color: theme.primary
                                    )
                                }
                            }
                            .padding(.horizontal, 20)
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text("Ближайшие события")
                                        .font(.system(size: 18, weight: .semibold))
                                        .foregroundColor(theme.onSurface)
                                    Spacer()
                                }
                                .padding(.horizontal, 20)
                                if events.isEmpty {
                                    EmptyStateView(
                                        icon: "calendar.badge.exclamationmark",
                                        text: "Нет ближайших событий"
                                    )
                                } else {
                                    ForEach(events) { event in
                                        EventRow(event: event, theme: theme)
                                    }
                                }
                            }
                            .padding(.top, 8)
                            .padding(.horizontal, 20)
                            Spacer(minLength: 20)
                        }
                    }
                    .refreshable {
                        await refreshData()
                    }
                }
            }
            .navigationTitle("Дашборд")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await loadData()
            }
        }
    }

    private func loadData() async {
        isLoading = true
        do {
            async let stats = api.fetchDashboardStats()
            async let events = api.fetchEvents()
            self.stats = try await stats
            self.events = try await events
        } catch {}
        isLoading = false
    }

    private func refreshData() async {
        await loadData()
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(color)
                Spacer()
            }
            Text(value)
                .font(.system(size: 26, weight: .bold))
                .foregroundColor(Color("MeshOnSurface"))
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color("MeshOnSurfaceVariant"))
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 120, alignment: .topLeading)
        .background(Color("MeshSurfaceContainer"))
        .clipShape(ExpressiveCardShape())
    }
}

struct EventRow: View {
    let event: Event
    let theme: AppTheme

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "circle.fill")
                .font(.system(size: 10))
                .foregroundColor(theme.primary)
            VStack(alignment: .leading, spacing: 2) {
                Text(event.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(theme.onSurface)
                if let desc = event.description {
                    Text(desc)
                        .font(.system(size: 13))
                        .foregroundColor(theme.onSurfaceVariant)
                        .lineLimit(2)
                }
                Text(event.date, style: .date)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(theme.outline)
        }
        .padding(12)
        .background(Color("MeshSurfaceContainerLow"))
        .clipShape(SmallPillShape())
    }
}

struct EmptyStateView: View {
    let icon: String
    let text: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundColor(Color("MeshOutline"))
            Text(text)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(Color("MeshOnSurfaceVariant"))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}