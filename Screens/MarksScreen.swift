//
//  MarksScreen.swift
//  MeshExpressive
//
//  Оценки — порт MarksScreen.kt.
//

import SwiftUI

struct MarksScreen: View {
    @EnvironmentObject var theme: AppTheme

    @State private var mode = 0
    @State private var expanded: Set<String> = ["alg"]

    private let modes = ["По предметам", "По датам"]

    var body: some View {
        ZStack(alignment: .top) {
            theme.surface.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        gpaSummary
                        modeRow

                        if mode == 0 {
                            subjectList
                        } else {
                            dateList
                        }

                        Spacer(minLength: 24)
                    }
                    .padding(.top, 8)
                }
            }
        }
    }

    // MARK: - Шапка

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Оценки")
                    .font(.mesh(28, .bold, rounded: true))
                    .foregroundColor(theme.onSurface)
                Text("2-я четверть · итоги на 10 декабря")
                    .font(.mesh(13))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            Spacer()
            ZStack {
                Circle()
                    .fill(theme.goldContainer)
                    .frame(width: 44, height: 44)
                Image(systemName: "star.fill")
                    .font(.mesh(17, .semibold))
                    .foregroundColor(theme.gold)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 10)
    }

    // MARK: - Сводка

    private var gpaSummary: some View {
        MeshCard(padding: 16) {
            HStack(spacing: 16) {
                VStack(spacing: 2) {
                    Text(String(format: "%.2f", DemoData.gpa).replacingOccurrences(of: ".", with: ","))
                        .font(.mesh(38, .bold, rounded: true))
                        .foregroundColor(theme.primary)
                    Text("средний балл")
                        .font(.mesh(11, .medium))
                        .foregroundColor(theme.onSurfaceVariant)
                }
                .frame(width: 100)

                VStack(spacing: 10) {
                    ForEach([5, 4, 3, 2], id: \.self) { value in
                        let count = countMarks(value)
                        HStack(spacing: 8) {
                            Text("\(value)")
                                .font(.mesh(12, .bold))
                                .foregroundColor(theme.scoreColor(value))
                                .frame(width: 12)
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    Capsule().fill(theme.surfaceContainerHighest)
                                    Capsule()
                                        .fill(theme.scoreColor(value))
                                        .frame(width: max(3, geo.size.width * CGFloat(Double(count) / Double(max(totalMarks, 1)))))
                                }
                            }
                            .frame(height: 6)
                            Text("\(count)")
                                .font(.mesh(11, .medium))
                                .foregroundColor(theme.onSurfaceVariant)
                                .frame(width: 22, alignment: .trailing)
                        }
                    }
                }
            }
        }
        .padding(.horizontal, 16)
    }

    private var modeRow: some View {
        HStack(spacing: 8) {
            ForEach(0..<modes.count, id: \.self) { index in
                MeshChip(title: modes[index], selected: mode == index) {
                    withAnimation(.easeInOut(duration: 0.2)) { mode = index }
                }
            }
            Spacer()
        }
        .padding(.horizontal, 20)
    }

    // MARK: - По предметам

    private var subjectList: some View {
        VStack(spacing: 10) {
            ForEach(DemoData.subjects) { subject in
                subjectCard(subject)
            }
        }
        .padding(.horizontal, 16)
    }

    private func subjectCard(_ subject: Subject) -> some View {
        let isOpen = expanded.contains(subject.id)
        return MeshCard(padding: 14) {
            VStack(spacing: 12) {
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        if isOpen { expanded.remove(subject.id) } else { expanded.insert(subject.id) }
                    }
                }) {
                    HStack(spacing: 12) {
                        IconTile(icon: subject.icon, tint: DemoData.tint(subject.tintIndex, theme), size: 42)

                        VStack(alignment: .leading, spacing: 3) {
                            Text(subject.name)
                                .font(.mesh(15, .semibold))
                                .foregroundColor(theme.onSurface)
                                .lineLimit(1)
                            Text(subject.teacher)
                                .font(.mesh(11))
                                .foregroundColor(theme.onSurfaceVariant)
                                .lineLimit(1)
                        }

                        Spacer(minLength: 4)

                        Text(subject.averageText)
                            .font(.mesh(18, .bold, rounded: true))
                            .foregroundColor(theme.scoreColor(Int(subject.average.rounded())))

                        Image(systemName: isOpen ? "chevron.up" : "chevron.down")
                            .font(.mesh(11, .semibold))
                            .foregroundColor(theme.outline)
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)

                if isOpen {
                    DividerLine()
                    HStack(spacing: 8) {
                        ForEach(Array(subject.marks.enumerated()), id: \.offset) { _, mark in
                            ScoreBadge(value: mark, size: 34)
                        }
                        Spacer()
                        NavigationLink(destination: SubjectDetailScreen(subject: subject).navigationBarHidden(true)) {
                            Text("Детали")
                                .font(.mesh(12, .semibold))
                                .foregroundColor(theme.primary)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    // MARK: - По датам

    private var dateList: some View {
        VStack(spacing: 10) {
            ForEach(DemoData.recentMarks) { mark in
                MeshCard(padding: 14) {
                    HStack(spacing: 12) {
                        ScoreBadge(value: mark.value, size: 42)
                        VStack(alignment: .leading, spacing: 3) {
                            Text(mark.subject)
                                .font(.mesh(15, .semibold))
                                .foregroundColor(theme.onSurface)
                            Text("\(mark.comment) · вес \(mark.weight)")
                                .font(.mesh(11))
                                .foregroundColor(theme.onSurfaceVariant)
                        }
                        Spacer()
                        Text(mark.date)
                            .font(.mesh(11, .medium))
                            .foregroundColor(theme.onSurfaceVariant)
                    }
                }
            }
        }
        .padding(.horizontal, 16)
    }

    // MARK: - Подсчёты

    private func countMarks(_ value: Int) -> Int {
        DemoData.subjects.reduce(0) { partial, subject in
            partial + subject.marks.filter { $0 == value }.count
        }
    }

    private var totalMarks: Int {
        DemoData.subjects.reduce(0) { $0 + $1.marks.count }
    }
}

// MARK: - Детали предмета

struct SubjectDetailScreen: View {
    @EnvironmentObject var theme: AppTheme
    @Environment(\.presentationMode) var presentationMode
    let subject: Subject

    private var subjectMarks: [Mark] {
        DemoData.recentMarks.filter { $0.subject == subject.name }
    }

    var body: some View {
        ScreenScaffold(title: subject.name, subtitle: subject.teacher, showBack: true) {
            MeshCard(padding: 18) {
                HStack(spacing: 18) {
                    VStack(spacing: 2) {
                        Text(subject.averageText)
                            .font(.mesh(40, .bold, rounded: true))
                            .foregroundColor(theme.scoreColor(Int(subject.average.rounded())))
                        Text("средний балл")
                            .font(.mesh(11))
                            .foregroundColor(theme.onSurfaceVariant)
                    }
                    DividerLine()
                        .frame(width: 1, height: 50)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Оценок: \(subject.marks.count)")
                            .font(.mesh(14, .semibold))
                            .foregroundColor(theme.onSurface)
                        Text("Итоговая: \(subject.average >= 4.5 ? "5" : subject.average >= 3.5 ? "4" : "3")")
                            .font(.mesh(13))
                            .foregroundColor(theme.onSurfaceVariant)
                        Text("2-я четверть")
                            .font(.mesh(12))
                            .foregroundColor(theme.primary)
                    }
                    Spacer()
                }
            }

            VStack(spacing: 10) {
                SectionHeader(title: "Все оценки")
                ForEach(subjectMarks) { mark in
                    MeshCard(padding: 14) {
                        HStack(spacing: 12) {
                            ScoreBadge(value: mark.value, size: 40)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(mark.comment)
                                    .font(.mesh(14, .semibold))
                                    .foregroundColor(theme.onSurface)
                                Text("Вес \(mark.weight) · \(mark.date)")
                                    .font(.mesh(11))
                                    .foregroundColor(theme.onSurfaceVariant)
                            }
                            Spacer()
                        }
                    }
                }
            }

            if subjectMarks.isEmpty {
                EmptyStateView(icon: "star",
                               title: "Пока нет оценок",
                               message: "Оценки появятся после проверки работ")
            }
        }
    }
}
