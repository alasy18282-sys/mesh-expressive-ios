//
//  HomeworkScreen.swift
//  MeshExpressive
//
//  Домашние задания — порт HomeworkScreen.kt.
//

import SwiftUI

struct HomeworkScreen: View {
    @EnvironmentObject var theme: AppTheme

    @State private var filter = 0
    @State private var done: Set<String> = ["h1", "h5"]

    private let filters = ["Все", "Активные", "Выполненные"]

    private var items: [Homework] {
        switch filter {
        case 1: return DemoData.homework.filter { !done.contains($0.id) }
        case 2: return DemoData.homework.filter { done.contains($0.id) }
        default: return DemoData.homework
        }
    }

    private var activeCount: Int {
        DemoData.homework.filter { !done.contains($0.id) }.count
    }

    var body: some View {
        ZStack(alignment: .top) {
            theme.surface.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        summaryCard
                        filterRow

                        if items.isEmpty {
                            EmptyStateView(icon: "checkmark.seal.fill",
                                           title: "Всё выполнено",
                                           message: "В этой категории нет заданий")
                                .padding(.horizontal, 16)
                        } else {
                            VStack(spacing: 12) {
                                ForEach(items) { item in
                                    HomeworkCard(
                                        homework: item,
                                        isDone: Binding(
                                            get: { done.contains(item.id) },
                                            set: { value in
                                                if value { done.insert(item.id) } else { done.remove(item.id) }
                                            }
                                        ),
                                        showDescription: true
                                    )
                                }
                            }
                            .padding(.horizontal, 16)
                        }

                        Spacer(minLength: 24)
                    }
                    .padding(.top, 8)
                }
            }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Задания")
                    .font(.mesh(28, .bold, rounded: true))
                    .foregroundColor(theme.onSurface)
                Text("Домашняя работа и проекты")
                    .font(.mesh(13))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            Spacer()
            ZStack {
                Circle()
                    .fill(theme.primaryContainer)
                    .frame(width: 44, height: 44)
                Image(systemName: "checklist")
                    .font(.mesh(18, .semibold))
                    .foregroundColor(theme.onPrimaryContainer)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 10)
    }

    private var summaryCard: some View {
        MeshCard(padding: 16) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .stroke(theme.surfaceContainerHighest, lineWidth: 8)
                    Circle()
                        .trim(from: 0, to: CGFloat(DemoData.doneHomework) / CGFloat(DemoData.totalHomework))
                        .stroke(theme.success, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                    Text("\(Int(Double(DemoData.doneHomework) / Double(DemoData.totalHomework) * 100))%")
                        .font(.mesh(15, .bold, rounded: true))
                        .foregroundColor(theme.onSurface)
                }
                .frame(width: 68, height: 68)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Выполнено \(DemoData.doneHomework) из \(DemoData.totalHomework)")
                        .font(.mesh(15, .semibold))
                        .foregroundColor(theme.onSurface)
                    Text("Активных заданий: \(activeCount)")
                        .font(.mesh(13))
                        .foregroundColor(theme.onSurfaceVariant)
                    HStack(spacing: 5) {
                        Image(systemName: "flame.fill")
                            .font(.mesh(10))
                            .foregroundColor(theme.warning)
                        Text("2 задания с дедлайном сегодня")
                            .font(.mesh(11, .medium))
                            .foregroundColor(theme.warning)
                    }
                }
                Spacer(minLength: 0)
            }
        }
        .padding(.horizontal, 16)
    }

    private var filterRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(0..<filters.count, id: \.self) { index in
                    MeshChip(title: filters[index], selected: filter == index) {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            filter = index
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }
}
