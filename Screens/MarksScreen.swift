//
//  MarksScreen.swift
//  MeshExpressive
//
//  Список предметов с итоговыми оценками (по референсу «Оценки»).
//

import SwiftUI

struct MarksScreen: View {
    @EnvironmentObject var theme: AppTheme

    @State private var quarter = 0
    @State private var filter = 0

    private let quarters = ["1 четверть", "2 четверть", "3 четверть", "4 четверть"]
    private let filters = ["Предметы", "Даты"]

    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    TopBar(title: "Оценки")

                    MeshCard(padding: 24, cornerRadius: 30) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Средневешешный балл")
                                .font(.pixel(14, .medium))
                                .foregroundColor(theme.onSurfaceVariant)
                            Text("Средний балл: 4.67")
                                .font(.pixel(40, .bold))
                                .foregroundColor(.white)
                                .padding(.bottom, 4)
                            Text("1 четверть (1 сентября — 23 октября)")
                                .font(.pixel(13))
                                .foregroundColor(theme.onSurfaceVariant)
                        }
                    }
                    .padding(.horizontal, 20)

                    HStack(spacing: 10) {
                        ForEach(0..<quarters.count, id: \.self) { index in
                            PillChip(title: quarters[index], selected: quarter == index) {
                                quarter = index
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)

                    SectionHeader(title: "Оценки", subtitle: "\(DemoData.subjects.count) предметов")
                        .padding(.horizontal, 20)
                        .padding(.top, 24)

                    HStack(spacing: 10) {
                        ForEach(0..<filters.count, id: \.self) { index in
                            ActionPill(title: filters[index], selected: filter == index) {
                                filter = index
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 12)

                    VStack(spacing: 12) {
                        ForEach(DemoData.subjects, id: \.id) { subject in
                            SubjectRow(
                                name: subject.name,
                                subtitle: "0 оценок · Четвертная оценка выставлена",
                                grade: "Итог: \(DemoData.gradeFor(subject))",
                                average: subject.average >= 0 ? String(format: "%.2f", subject.average) : nil
                            )
                            .padding(.horizontal, 20)
                        }
                    }
                    .padding(.top, 8)
                    .padding(.bottom, 100)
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
