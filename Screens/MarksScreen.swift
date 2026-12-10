//
//  MarksScreen.swift
//  MeshExpressive
//
//  Экран оценок по предметам.
//  Аналог MarksScreen.kt с Android.
//

import SwiftUI

struct MarksScreen: View {
    @EnvironmentObject var theme: AppTheme
    @StateObject private var api = MeshApiService.shared

    @State private var subjectMarks: [SubjectMarks] = []
    @State private var isLoading = true

    var body: some View {
        NavigationView {
            ZStack {
                theme.surface.ignoresSafeArea()

                if isLoading {
                    ProgressView("Загрузка оценок...")
                } else {
                    List {
                        ForEach(subjectMarks) { subject in
                            Section {
                                ForEach(subject.marks) { mark in
                                    MarkRow(mark: mark, theme: theme)
                                }
                            } header: {
                                HStack {
                                    Text(subject.subjectName)
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundColor(theme.onSurface)
                                    Spacer()
                                    Text(String(format: "Ср. балл: %.2f", subject.average))
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(theme.primary)
                                }
                                .textCase(nil)
                            }
                        }
                    }
                    .listStyle(InsetGroupedListStyle())
                    .refreshable {
                        await loadMarks()
                    }
                }
            }
            .navigationTitle("Оценки")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await loadMarks()
            }
        }
    }

    private func loadMarks() async {
        isLoading = true
        do {
            subjectMarks = try await api.fetchMarks()
        } catch {
            // Ошибка загрузки
        }
        isLoading = false
    }
}

// MARK: - MarkRow

struct MarkRow: View {
    let mark: Mark
    let theme: AppTheme

    var body: some View {
        HStack(spacing: 14) {
            // Значок типа оценки
            Image(systemName: markIcon(for: mark.type))
                .font(.system(size: 16))
                .foregroundColor(markColor(for: mark.value))
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 2) {
                Text(mark.subjectName)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(theme.onSurface)
                Text(mark.date, style: .date)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }

            Spacer()

            // Значение оценки
            VStack(alignment: .trailing, spacing: 2) {
                Text("\(mark.value)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(markColor(for: mark.value))
                Text("/\(mark.maxValue)")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }

            if mark.isAbsent {
                Text("Н")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(theme.error)
                    .clipShape(SmallPillShape())
            }
        }
        .padding(.vertical, 4)
    }

    private func markColor(for value: Int) -> Color {
        switch value {
        case 5: return Color("MeshMark5")
        case 4: return Color("MeshMark4")
        case 3: return Color("MeshMark3")
        case 2: return Color("MeshMark2")
        default: return theme.onSurfaceVariant
        }
    }

    private func markIcon(for type: String) -> String {
        switch type.lowercased() {
        case "контрольная": return "checkmark.seal.fill"
        case "экзамен": return "star.fill"
        case "текущая": return "checkmark.circle.fill"
        default: return "circle.fill"
        }
    }
}