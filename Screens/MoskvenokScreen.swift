//
//  MoskvenokScreen.swift
//  MeshExpressive
//
//  Карта «Москвёнок» — порт MoskvenokScreen.kt.
//

import SwiftUI

struct MoskvenokScreen: View {
    @EnvironmentObject var theme: AppTheme

    private let passes: [(String, String, String)] = [
        ("10 декабря", "Вход в школу", "08:12"),
        ("10 декабря", "Выход из школы", "15:04"),
        ("9 декабря", "Вход в школу", "08:21"),
        ("9 декабря", "Обед в столовой", "12:35"),
        ("9 декабря", "Выход из школы", "14:58"),
        ("8 декабря", "Вход в школу", "08:15")
    ]

    var body: some View {
        ScreenScaffold(title: "Карта «Москвёнок»", subtitle: "Проходы и баланс", showBack: true) {
            cardVisual

            HStack(spacing: 12) {
                StatTile(icon: "rublesign.circle.fill", value: "845 ₽", caption: "Баланс", tint: theme.moskvenok)
                StatTile(icon: "door.left.hand.open", value: "126", caption: "Проходов за месяц", tint: theme.info)
            }

            VStack(spacing: 10) {
                SectionHeader(title: "История проходов", subtitle: "Последние 7 дней")
                MeshCard(padding: 8) {
                    VStack(spacing: 0) {
                        ForEach(Array(passes.enumerated()), id: \.offset) { index, item in
                            HStack(spacing: 12) {
                                IconTile(icon: item.1.contains("столовой") ? "fork.knife" : "door.left.hand.open",
                                         tint: theme.moskvenok, size: 38)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.1)
                                        .font(.mesh(14, .semibold))
                                        .foregroundColor(theme.onSurface)
                                    Text(item.0)
                                        .font(.mesh(11))
                                        .foregroundColor(theme.onSurfaceVariant)
                                }
                                Spacer()
                                Text(item.2)
                                    .font(.mesh(13, .semibold))
                                    .foregroundColor(theme.onSurfaceVariant)
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 9)
                            if index < passes.count - 1 {
                                DividerLine().padding(.leading, 54)
                            }
                        }
                    }
                }
            }

            MeshCard(background: theme.moskvenokContainer) {
                HStack(spacing: 12) {
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(theme.moskvenok)
                    Text("Карта используется для оплаты питания и прохода в школу. Пополнение — в разделе «Питание».")
                        .font(.mesh(12))
                        .foregroundColor(theme.onSurface)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }

    private var cardVisual: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Text("МОСКВЁНОК")
                    .font(.mesh(12, .bold))
                    .foregroundColor(.white)
                    .tracking(1.4)
                Spacer()
                Image(systemName: "wave.3.right")
                    .font(.mesh(16, .semibold))
                    .foregroundColor(.white.opacity(0.85))
            }

            Spacer(minLength: 10)

            Text("••••  ••••  ••••  2211")
                .font(.mesh(19, .semibold, rounded: true))
                .foregroundColor(.white)
                .tracking(1.2)

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("ВЛАДЕЛЕЦ")
                        .font(.mesh(8, .semibold))
                        .foregroundColor(.white.opacity(0.6))
                    Text("IVANOV A. D.")
                        .font(.mesh(12, .semibold))
                        .foregroundColor(.white)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text("КЛАСС")
                        .font(.mesh(8, .semibold))
                        .foregroundColor(.white.opacity(0.6))
                    Text("9 «Б»")
                        .font(.mesh(12, .semibold))
                        .foregroundColor(.white)
                }
            }
        }
        .padding(20)
        .frame(height: 190)
        .background(
            LinearGradient(colors: [theme.moskvenok, Color(hex: 0x01579B), theme.primary],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(ExpressiveCardShape(radius: 26))
        .overlay(alignment: .bottomTrailing) {
            Circle()
                .stroke(Color.white.opacity(0.14), lineWidth: 22)
                .frame(width: 130, height: 130)
                .offset(x: 34, y: 34)
        }
        .shadow(color: theme.moskvenok.opacity(0.35), radius: 18, x: 0, y: 10)
    }
}
