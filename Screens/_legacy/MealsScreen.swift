//
//  MealsScreen.swift
//  MeshExpressive
//
//  Питание «Москвёнок» — порт MealsScreen.kt.
//

import SwiftUI

struct MealsScreen: View {
    @EnvironmentObject var theme: AppTheme
    @State private var segment = 0
    @State private var showTopUp = false

    private let segments = ["Меню", "Операции"]

    var body: some View {
        ScreenScaffold(title: "Питание", subtitle: "Баланс и школьное меню", showBack: true) {
            balanceCard

            HStack(spacing: 8) {
                ForEach(0..<segments.count, id: \.self) { index in
                    MeshChip(title: segments[index], selected: segment == index) {
                        withAnimation(.easeInOut(duration: 0.2)) { segment = index }
                    }
                }
                Spacer()
            }

            if segment == 0 {
                VStack(spacing: 10) {
                    SectionHeader(title: "Меню на неделю")
                    ForEach(DemoData.mealDays) { day in
                        MeshCard(padding: 14) {
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    Text(day.date)
                                        .font(.mesh(15, .semibold))
                                        .foregroundColor(theme.onSurface)
                                    Spacer()
                                    Text(day.isPaid ? "Оплачено" : "Не оплачено")
                                        .font(.mesh(10, .semibold))
                                        .foregroundColor(day.isPaid ? theme.success : theme.warning)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 3)
                                        .background(day.isPaid ? theme.successContainer : theme.warningContainer)
                                        .clipShape(PillShape())
                                }
                                mealRow(icon: "sunrise.fill", title: "Завтрак", text: day.breakfast, tint: theme.warning)
                                mealRow(icon: "sun.max.fill", title: "Обед", text: day.lunch, tint: theme.primary)
                            }
                        }
                    }
                }
            } else {
                VStack(spacing: 10) {
                    SectionHeader(title: "История операций")
                    MeshCard(padding: 8) {
                        VStack(spacing: 0) {
                            ForEach(Array(DemoData.mealTransactions.enumerated()), id: \.element.id) { index, item in
                                HStack(spacing: 12) {
                                    IconTile(icon: item.icon,
                                             tint: item.amount > 0 ? theme.success : theme.warning,
                                             size: 40)
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(item.title)
                                            .font(.mesh(14, .semibold))
                                            .foregroundColor(theme.onSurface)
                                        Text(item.date)
                                            .font(.mesh(11))
                                            .foregroundColor(theme.onSurfaceVariant)
                                    }
                                    Spacer()
                                    Text(amountText(item.amount))
                                        .font(.mesh(14, .bold, rounded: true))
                                        .foregroundColor(item.amount > 0 ? theme.success : theme.onSurface)
                                }
                                .padding(.horizontal, 8)
                                .padding(.vertical, 10)
                                if index < DemoData.mealTransactions.count - 1 {
                                    DividerLine().padding(.leading, 56)
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private var balanceCard: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Баланс «Москвёнок»")
                        .font(.mesh(13, .medium))
                        .foregroundColor(.white.opacity(0.85))
                    Text(amountText(DemoData.mealsBalance))
                        .font(.mesh(34, .bold, rounded: true))
                        .foregroundColor(.white)
                }
                Spacer()
                Image(systemName: "fork.knife")
                    .font(.mesh(28, .semibold))
                    .foregroundColor(.white.opacity(0.35))
            }

            HStack(spacing: 10) {
                Button(action: { showTopUp = true }) {
                    HStack(spacing: 6) {
                        Image(systemName: "plus.circle.fill")
                        Text("Пополнить")
                            .font(.mesh(14, .semibold))
                    }
                    .foregroundColor(theme.primary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 11)
                    .background(Color.white)
                    .clipShape(PillShape())
                }
                .buttonStyle(.plain)

                HStack(spacing: 6) {
                    Image(systemName: "clock.fill")
                        .font(.mesh(11))
                    Text("Автоплатёж 500 ₽")
                        .font(.mesh(12, .medium))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(Color.white.opacity(0.18))
                .clipShape(PillShape())
            }
        }
        .padding(18)
        .background(
            LinearGradient(colors: [theme.success, Color(hex: 0x1B5E20)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(ExpressiveCardShape(radius: 26))
        .alert(isPresented: $showTopUp) {
            Alert(title: Text("Пополнение"),
                  message: Text("В демо-режиме платёж не выполняется. В реальном аккаунте откроется форма «Москвёнка»."),
                  dismissButton: .default(Text("Понятно")))
        }
    }

    private func mealRow(icon: String, title: String, text: String, tint: Color) -> some View {
        HStack(alignment: .top, spacing: 10) {
            IconTile(icon: icon, tint: tint, size: 34)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.mesh(11, .semibold))
                    .foregroundColor(theme.onSurfaceVariant)
                Text(text)
                    .font(.mesh(13))
                    .foregroundColor(theme.onSurface)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private func amountText(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        formatter.groupingSeparator = " "
        formatter.decimalSeparator = ","
        let text = formatter.string(from: NSNumber(value: abs(value))) ?? "0"
        let sign = value < 0 ? "−" : ""
        return "\(sign)\(text) ₽"
    }
}
