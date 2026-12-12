//
//  AttendanceScreen.swift
//  MeshExpressive
//
//  Посещаемость и ЕМИАС — порт AttendanceScreen.kt.
//

import SwiftUI

struct AttendanceScreen: View {
    @EnvironmentObject var theme: AppTheme

    private var absences: Int { DemoData.attendance.filter { $0.isAbsent }.count }

    var body: some View {
        ScreenScaffold(title: "Посещаемость", subtitle: "ЕМИАС · 2-я четверть", showBack: true) {
            MeshCard(padding: 18) {
                HStack(spacing: 18) {
                    ZStack {
                        Circle()
                            .stroke(theme.surfaceContainerHighest, lineWidth: 9)
                        Circle()
                            .trim(from: 0, to: CGFloat(DemoData.attendanceRate))
                            .stroke(theme.success, style: StrokeStyle(lineWidth: 9, lineCap: .round))
                            .rotationEffect(.degrees(-90))
                        Text("97%")
                            .font(.mesh(17, .bold, rounded: true))
                            .foregroundColor(theme.onSurface)
                    }
                    .frame(width: 78, height: 78)

                    VStack(alignment: .leading, spacing: 5) {
                        Text("Посещено 126 из 130 уроков")
                            .font(.mesh(14, .semibold))
                            .foregroundColor(theme.onSurface)
                        Text("Пропусков: \(absences) · опозданий: 1")
                            .font(.mesh(12))
                            .foregroundColor(theme.onSurfaceVariant)
                        HStack(spacing: 5) {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.mesh(10))
                            Text("Без неуважительных пропусков")
                                .font(.mesh(11, .medium))
                        }
                        .foregroundColor(theme.success)
                    }
                    Spacer(minLength: 0)
                }
            }

            HStack(spacing: 12) {
                StatTile(icon: "checkmark.circle.fill", value: "126", caption: "Посещено", tint: theme.success)
                StatTile(icon: "xmark.circle.fill", value: "\(absences)", caption: "Пропущено", tint: theme.error)
            }

            VStack(spacing: 10) {
                SectionHeader(title: "Журнал", subtitle: "Отметки учителей")
                MeshCard(padding: 8) {
                    VStack(spacing: 0) {
                        ForEach(Array(DemoData.attendance.enumerated()), id: \.element.id) { index, record in
                            HStack(spacing: 12) {
                                IconTile(icon: record.isAbsent ? "xmark.circle.fill" : "checkmark.circle.fill",
                                         tint: record.isAbsent ? theme.error : theme.success, size: 40)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(record.subject)
                                        .font(.mesh(14, .semibold))
                                        .foregroundColor(theme.onSurface)
                                    Text(record.reason.isEmpty ? record.date : "\(record.date) · \(record.reason)")
                                        .font(.mesh(11))
                                        .foregroundColor(theme.onSurfaceVariant)
                                }
                                Spacer()
                                Text(record.status)
                                    .font(.mesh(11, .semibold))
                                    .foregroundColor(record.isAbsent ? theme.error : theme.success)
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 4)
                                    .background(record.isAbsent ? theme.errorContainer : theme.successContainer)
                                    .clipShape(PillShape())
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 9)
                            if index < DemoData.attendance.count - 1 {
                                DividerLine().padding(.leading, 56)
                            }
                        }
                    }
                }
            }
        }
    }
}
