//
//  ClassmatesScreen.swift
//  MeshExpressive
//
//  Мой класс — порт ClassmatesScreen.kt.
//

import SwiftUI

struct ClassmatesScreen: View {
    @EnvironmentObject var theme: AppTheme
    @State private var query = ""

    private var filtered: [Classmate] {
        if query.trimmingCharacters(in: .whitespaces).isEmpty { return DemoData.classmates }
        return DemoData.classmates.filter { $0.name.lowercased().contains(query.lowercased()) }
    }

    private var online: Int { DemoData.classmates.filter { $0.isOnline }.count }

    var body: some View {
        ScreenScaffold(title: "Мой класс", subtitle: "9 «Б» · \(DemoData.classmates.count) учеников", showBack: true) {
            HStack(spacing: 12) {
                StatTile(icon: "person.fill.checkmark", value: "\(online)", caption: "Сейчас в сети", tint: theme.success)
                StatTile(icon: "building.columns.fill", value: "каб. 214", caption: "Классный кабинет", tint: theme.primary)
            }

            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .font(.mesh(15))
                    .foregroundColor(theme.onSurfaceVariant)
                TextField("Поиск одноклассника", text: $query)
                    .font(.mesh(14))
                    .foregroundColor(theme.onSurface)
                if !query.isEmpty {
                    Button(action: { query = "" }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(theme.outline)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(theme.surfaceContainerLow)
            .clipShape(PillShape())

            if filtered.isEmpty {
                EmptyStateView(icon: "person.slash", title: "Никого не нашли",
                               message: "Попробуйте изменить запрос")
            } else {
                MeshCard(padding: 8) {
                    VStack(spacing: 0) {
                        ForEach(Array(filtered.enumerated()), id: \.element.id) { index, person in
                            HStack(spacing: 12) {
                                ZStack(alignment: .bottomTrailing) {
                                    AvatarView(initials: initials(person.name),
                                               size: 42)
                                        .background(DemoData.tint(person.tintIndex, theme))
                                    Circle()
                                        .fill(person.isOnline ? theme.success : theme.outlineVariant)
                                        .frame(width: 11, height: 11)
                                        .overlay(Circle().stroke(theme.surfaceContainer, lineWidth: 2))
                                }
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(person.name)
                                        .font(.mesh(15, .semibold))
                                        .foregroundColor(theme.onSurface)
                                    Text(person.status)
                                        .font(.mesh(11))
                                        .foregroundColor(person.isOnline ? theme.success : theme.onSurfaceVariant)
                                }
                                Spacer()
                                Image(systemName: "message.fill")
                                    .font(.mesh(15))
                                    .foregroundColor(theme.primary)
                                    .frame(width: 36, height: 36)
                                    .background(theme.primaryContainer.opacity(0.6))
                                    .clipShape(Circle())
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 9)
                            if index < filtered.count - 1 {
                                DividerLine().padding(.leading, 56)
                            }
                        }
                    }
                }
            }
        }
    }

    private func initials(_ name: String) -> String {
        let parts = name.split(separator: " ")
        let first = parts.first?.first.map(String.init) ?? "?"
        let last = parts.count > 1 ? (parts.last?.first.map(String.init) ?? "") : ""
        return (first + last).uppercased()
    }
}
