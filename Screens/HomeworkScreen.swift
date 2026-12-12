//
//  HomeworkScreen.swift
//  MeshExpressive
//
//  Домашние задания (минималистичный, по референсу).
//

import SwiftUI

struct HomeworkScreen: View {
    @EnvironmentObject var theme: AppTheme

    @State private var filter = 1  // 0 = На завтра, 1 = Все, 2 = Неисполненные, 3 = с ЦДЗ

    private let filters = ["На завтра", "Все", "Неисполненные", "с ЦДЗ"]

    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    TopBar(title: "Задания")

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Домашние задания")
                            .font(.pixel(28, .bold))
                            .foregroundColor(.white)
                        Text("1 осталось сдать")
                            .font(.pixel(14))
                            .foregroundColor(theme.onSurfaceVariant)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                    // Фильтры (капсулы)
                    HStack(spacing: 10) {
                        ForEach(0..<filters.count, id: \.self) { index in
                            ActionPill(title: filters[index], selected: filter == index) {
                                filter = index
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)

                    // Список заданий
                    VStack(spacing: 12) {
                        ForEach(DemoData.homework) { hw in
                            HomeworkRow(homework: hw)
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

// MARK: - Строка домашнего задания

struct HomeworkRow: View {
    @EnvironmentObject var theme: AppTheme
    let homework: Homework

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                CheckCircle(isOn: homework.isDone, action: {})
                VStack(alignment: .leading, spacing: 4) {
                    Text(homework.subject)
                        .font(.pixel(20, .semibold))
                        .foregroundColor(.white)
                    Text(homework.title)
                        .font(.pixel(15))
                        .foregroundColor(.white)
                }
                Spacer()
                Text(homework.dueDate)
                    .font(.pixel(14, .medium))
                    .foregroundColor(theme.onSurfaceVariant)
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(hex: 0x1C1C1C))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
