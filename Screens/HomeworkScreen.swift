//
//  HomeworkScreen.swift
//  MeshExpressive
//

import SwiftUI

struct HomeworkScreen: View {
    @EnvironmentObject var theme: AppTheme
    @StateObject private var api = MeshApiService.shared

    @State private var homework: [Homework] = []
    @State private var isLoading = true

    var body: some View {
        NavigationView {
            ZStack {
                theme.surface.ignoresSafeArea()
                if isLoading {
                    ProgressView("Загрузка заданий...")
                } else {
                    List {
                        ForEach(homework) { item in
                            HomeworkRow(item: item, theme: theme)
                        }
                    }
                    .listStyle(InsetGroupedListStyle())
                    .refreshable {
                        await loadHomework()
                    }
                }
            }
            .navigationTitle("Домашнее задание")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await loadHomework()
            }
        }
    }

    private func loadHomework() async {
        isLoading = true
        do {
            homework = try await api.fetchHomework()
        } catch {}
        isLoading = false
    }
}

struct HomeworkRow: View {
    let item: Homework
    let theme: AppTheme

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(item.subjectName)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(theme.primary)
                Spacer()
                Text(item.dueDate, style: .date)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            Text(item.title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(theme.onSurface)
            if let desc = item.description, !desc.isEmpty {
                Text(desc)
                    .font(.system(size: 14))
                    .foregroundColor(theme.onSurfaceVariant)
                    .lineLimit(3)
            }
            if !item.attachments.isEmpty {
                HStack {
                    Image(systemName: "paperclip.fill")
                        .font(.system(size: 14))
                        .foregroundColor(theme.onSurfaceVariant)
                    Text("(item.attachments.count) вложение(я)")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(theme.onSurfaceVariant)
                }
                .padding(.top, 4)
            }
            HStack {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 16))
                    .foregroundColor(item.isCompleted ? Color.green : theme.outline)
                Text(item.isCompleted ? "Выполнено" : "Не выполнено")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(item.isCompleted ? Color.green : theme.onSurfaceVariant)
            }
            .padding(.top, 6)
        }
        .padding(14)
        .background(Color("MeshSurfaceContainer"))
        .clipShape(ExpressiveCardShape())
        .padding(.horizontal, 20)
        .padding(.vertical, 4)
    }
}