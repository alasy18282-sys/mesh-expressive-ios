//
//  SoftSkillsScreen.swift
//  MeshExpressive
//
//  Учебные навыки (Soft skills) — порт SoftSkillsScreen.kt.
//

import SwiftUI

struct SoftSkillsScreen: View {
    @EnvironmentObject var theme: AppTheme

    private var average: Double {
        DemoData.softSkills.reduce(0) { $0 + $1.value } / Double(DemoData.softSkills.count)
    }

    var body: some View {
        ScreenScaffold(title: "Учебные навыки", subtitle: "Профиль компетенций", showBack: true) {
            MeshCard(padding: 18) {
                HStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .stroke(theme.surfaceContainerHighest, lineWidth: 9)
                        Circle()
                            .trim(from: 0, to: CGFloat(average))
                            .stroke(theme.primary, style: StrokeStyle(lineWidth: 9, lineCap: .round))
                            .rotationEffect(.degrees(-90))
                        Text("\(Int(average * 100))")
                            .font(.mesh(19, .bold, rounded: true))
                            .foregroundColor(theme.onSurface)
                    }
                    .frame(width: 82, height: 82)

                    VStack(alignment: .leading, spacing: 5) {
                        Text("Индекс навыков")
                            .font(.mesh(15, .semibold))
                            .foregroundColor(theme.onSurface)
                        Text("Выше среднего по классу на 12%")
                            .font(.mesh(12))
                            .foregroundColor(theme.onSurfaceVariant)
                        HStack(spacing: 5) {
                            Image(systemName: "arrow.up.right")
                                .font(.mesh(10, .bold))
                            Text("Рост за четверть +6%")
                                .font(.mesh(11, .semibold))
                        }
                        .foregroundColor(theme.success)
                    }
                    Spacer(minLength: 0)
                }
            }

            VStack(spacing: 12) {
                SectionHeader(title: "Компетенции", subtitle: "Оценка на основе учебной активности")
                ForEach(DemoData.softSkills) { skill in
                    MeshCard(padding: 14) {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack(spacing: 10) {
                                IconTile(icon: skill.icon, tint: theme.primary, size: 38)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(skill.name)
                                        .font(.mesh(14, .semibold))
                                        .foregroundColor(theme.onSurface)
                                    Text(skill.level)
                                        .font(.mesh(11, .medium))
                                        .foregroundColor(theme.primary)
                                }
                                Spacer()
                                Text("\(Int(skill.value * 100))%")
                                    .font(.mesh(16, .bold, rounded: true))
                                    .foregroundColor(theme.onSurface)
                            }
                            ProgressRow(title: "Уровень", value: skill.value,
                                        caption: "\(Int(skill.value * 100))%", tint: theme.primary)
                            Text(skill.comment)
                                .font(.mesh(12))
                                .foregroundColor(theme.onSurfaceVariant)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
            }

            MeshCard(background: theme.primaryContainer.opacity(0.6)) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundColor(theme.primary)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Рекомендация")
                            .font(.mesh(13, .semibold))
                            .foregroundColor(theme.onPrimaryContainer)
                        Text("Попробуйте чаще брать роль организатора в групповых проектах — это укрепит командные навыки.")
                            .font(.mesh(12))
                            .foregroundColor(theme.onSurface)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }
}
