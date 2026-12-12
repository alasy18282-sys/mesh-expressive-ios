//
//  PortfolioScreen.swift
//  MeshExpressive
//
//  Портфолио и экзамены — порт PortfolioScreen.kt.
//

import SwiftUI

struct PortfolioScreen: View {
    @EnvironmentObject var theme: AppTheme
    @State private var tab = 0

    private let tabs = ["Достижения", "Экзамены", "Итоговые"]

    private let exams: [(String, String, String, String)] = [
        ("ОГЭ · Математика", "26 мая 2027", "9:00", "ППЭ № 1234"),
        ("ОГЭ · Русский язык", "2 июня 2027", "9:00", "ППЭ № 1234"),
        ("ОГЭ · Физика", "9 июня 2027", "9:00", "ППЭ № 1234"),
        ("ОГЭ · Информатика", "14 июня 2027", "9:00", "ППЭ № 1234")
    ]

    var body: some View {
        ScreenScaffold(title: "Портфолио", subtitle: "Достижения и экзамены", showBack: true) {
            HStack(spacing: 12) {
                StatTile(icon: "medal.fill", value: "\(DemoData.achievements.count)", caption: "Достижений", tint: theme.gold)
                StatTile(icon: "star.fill", value: "\(DemoData.stars)", caption: "Звёзд МЭШ", tint: theme.tertiary)
            }

            HStack(spacing: 8) {
                ForEach(0..<tabs.count, id: \.self) { index in
                    MeshChip(title: tabs[index], selected: tab == index) {
                        withAnimation(.easeInOut(duration: 0.2)) { tab = index }
                    }
                }
                Spacer()
            }

            if tab == 0 {
                VStack(spacing: 12) {
                    ForEach(DemoData.achievements) { item in
                        MeshCard(padding: 14) {
                            HStack(spacing: 12) {
                                IconTile(icon: item.icon, tint: theme.gold, size: 44)
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(item.title)
                                        .font(.mesh(14, .semibold))
                                        .foregroundColor(theme.onSurface)
                                        .fixedSize(horizontal: false, vertical: true)
                                    Text("\(item.category) · \(item.year)")
                                        .font(.mesh(11))
                                        .foregroundColor(theme.onSurfaceVariant)
                                }
                                Spacer(minLength: 4)
                                Text(item.result)
                                    .font(.mesh(11, .semibold))
                                    .foregroundColor(theme.gold)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(theme.goldContainer)
                                    .clipShape(PillShape())
                            }
                        }
                    }
                }
            } else if tab == 1 {
                VStack(spacing: 10) {
                    SectionHeader(title: "Расписание ОГЭ", subtitle: "2027 год")
                    ForEach(Array(exams.enumerated()), id: \.offset) { _, exam in
                        MeshCard(padding: 14) {
                            HStack(spacing: 12) {
                                IconTile(icon: "doc.text.fill", tint: theme.info, size: 42)
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(exam.0)
                                        .font(.mesh(14, .semibold))
                                        .foregroundColor(theme.onSurface)
                                    Text("\(exam.1) · \(exam.2)")
                                        .font(.mesh(11))
                                        .foregroundColor(theme.onSurfaceVariant)
                                    Text(exam.3)
                                        .font(.mesh(11))
                                        .foregroundColor(theme.onSurfaceVariant)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.mesh(12, .semibold))
                                    .foregroundColor(theme.outline)
                            }
                        }
                    }
                }
            } else {
                VStack(spacing: 10) {
                    SectionHeader(title: "Итоговые оценки", subtitle: "2-я четверть")
                    ForEach(DemoData.subjects, id: \.id) { subject in
                        MeshCard(padding: 12) {
                            HStack(spacing: 12) {
                                IconTile(icon: subject.icon, tint: DemoData.tint(subject.tintIndex, theme), size: 36)
                                Text(subject.name)
                                    .font(.mesh(14, .semibold))
                                    .foregroundColor(theme.onSurface)
                                Spacer()
                                Text(subject.average >= 4.5 ? "5" : subject.average >= 3.5 ? "4" : "3")
                                    .font(.mesh(18, .bold, rounded: true))
                                    .foregroundColor(theme.scoreColor(Int(subject.average.rounded())))
                                    .frame(width: 36, height: 36)
                                    .background(theme.scoreContainer(Int(subject.average.rounded())))
                                    .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
                            }
                        }
                    }
                }
            }
        }
    }
}
