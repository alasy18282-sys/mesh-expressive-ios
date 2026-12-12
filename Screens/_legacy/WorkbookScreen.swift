//
//  WorkbookScreen.swift
//  MeshExpressive
//
//  Электронная тетрадь — порт WorkbookScreen.kt.
//

import SwiftUI

struct WorkbookScreen: View {
    @EnvironmentObject var theme: AppTheme
    @State private var filter = 0

    private let filters = ["Все", "Проверено", "На проверке"]

    private var items: [WorkbookEntry] {
        switch filter {
        case 1: return DemoData.workbook.filter { $0.status == "Проверено" }
        case 2: return DemoData.workbook.filter { $0.status != "Проверено" }
        default: return DemoData.workbook
        }
    }

    var body: some View {
        ScreenScaffold(title: "Электронная тетрадь", subtitle: "Задания и проверка", showBack: true) {
            HStack(spacing: 12) {
                StatTile(icon: "checkmark.seal.fill", value: "4", caption: "Проверено", tint: theme.success)
                StatTile(icon: "clock.badge.questionmark", value: "2", caption: "На проверке", tint: theme.warning)
            }

            HStack(spacing: 8) {
                ForEach(0..<filters.count, id: \.self) { index in
                    MeshChip(title: filters[index], selected: filter == index) {
                        withAnimation(.easeInOut(duration: 0.2)) { filter = index }
                    }
                }
                Spacer()
            }

            if items.isEmpty {
                EmptyStateView(icon: "book.pages", title: "Записей нет",
                               message: "В этой категории пока ничего нет")
            } else {
                VStack(spacing: 10) {
                    ForEach(items) { entry in
                        MeshCard(padding: 14) {
                            HStack(spacing: 12) {
                                IconTile(icon: "doc.text.fill", tint: theme.info, size: 42)
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(entry.subject)
                                        .font(.mesh(11, .semibold))
                                        .foregroundColor(theme.info)
                                    Text(entry.task)
                                        .font(.mesh(14, .semibold))
                                        .foregroundColor(theme.onSurface)
                                        .lineLimit(2)
                                    Text(entry.date)
                                        .font(.mesh(11))
                                        .foregroundColor(theme.onSurfaceVariant)
                                }
                                Spacer(minLength: 4)
                                VStack(spacing: 6) {
                                    Text(entry.status)
                                        .font(.mesh(10, .semibold))
                                        .foregroundColor(statusColor(entry.status))
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 3)
                                        .background(statusContainer(entry.status))
                                        .clipShape(PillShape())
                                    if entry.score != "—" {
                                        Text(entry.score)
                                            .font(.mesh(20, .bold, rounded: true))
                                            .foregroundColor(theme.scoreColor(Int(entry.score) ?? 4))
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private func statusColor(_ status: String) -> Color {
        switch status {
        case "Проверено": return theme.success
        case "На доработке": return theme.error
        default: return theme.warning
        }
    }

    private func statusContainer(_ status: String) -> Color {
        switch status {
        case "Проверено": return theme.successContainer
        case "На доработке": return theme.errorContainer
        default: return theme.warningContainer
        }
    }
}
