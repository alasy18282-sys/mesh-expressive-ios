//
//  GiftsScreen.swift
//  MeshExpressive
//
//  Подарки и звёзды — порт GiftsScreen.kt.
//

import SwiftUI

struct GiftsScreen: View {
    @EnvironmentObject var theme: AppTheme
    @State private var stars = DemoData.stars
    @State private var redeemed: Set<String> = []
    @State private var alertText: String?

    var body: some View {
        ScreenScaffold(title: "Подарки и звёзды", subtitle: "Программа поощрения МЭШ", showBack: true) {
            starsCard

            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                ForEach(DemoData.gifts) { gift in
                    giftCard(gift)
                }
            }

            MeshCard(background: theme.goldContainer.opacity(0.7)) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Как получать звёзды")
                        .font(.mesh(14, .semibold))
                        .foregroundColor(theme.onSurface)
                    Text("Звёзды начисляются за активность: выполненные задания, участие в олимпиадах и школьных событиях.")
                        .font(.mesh(12))
                        .foregroundColor(theme.onSurfaceVariant)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .alert(isPresented: Binding(get: { alertText != nil }, set: { if !$0 { alertText = nil } })) {
            Alert(title: Text("Подарки"),
                  message: Text(alertText ?? ""),
                  dismissButton: .default(Text("Ок")))
        }
    }

    private var starsCard: some View {
        VStack(spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Мои звёзды")
                        .font(.mesh(13, .medium))
                        .foregroundColor(.white.opacity(0.85))
                    HStack(alignment: .firstTextBaseline, spacing: 6) {
                        Text("\(stars)")
                            .font(.mesh(38, .bold, rounded: true))
                            .foregroundColor(.white)
                        Image(systemName: "star.fill")
                            .font(.mesh(18))
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
                Spacer()
                Image(systemName: "gift.fill")
                    .font(.mesh(34, .semibold))
                    .foregroundColor(.white.opacity(0.35))
            }

            HStack(spacing: 8) {
                Image(systemName: "info.circle.fill")
                    .font(.mesh(12))
                Text("Хватит на \(affordableCount) подарков")
                    .font(.mesh(12, .medium))
                Spacer()
            }
            .foregroundColor(.white.opacity(0.9))
        }
        .padding(18)
        .background(
            LinearGradient(colors: [theme.gold, Color(hex: 0xE65100)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(ExpressiveCardShape(radius: 26))
    }

    private var affordableCount: Int {
        DemoData.gifts.filter { $0.cost <= stars }.count
    }

    private func giftCard(_ gift: GiftItem) -> some View {
        let isRedeemed = redeemed.contains(gift.id)
        let canBuy = gift.cost <= stars
        return VStack(alignment: .leading, spacing: 10) {
            HStack {
                IconTile(icon: gift.icon, tint: theme.gold, size: 40)
                Spacer()
                HStack(spacing: 3) {
                    Image(systemName: "star.fill")
                        .font(.mesh(10))
                    Text("\(gift.cost)")
                        .font(.mesh(12, .bold))
                }
                .foregroundColor(theme.gold)
            }

            Text(gift.title)
                .font(.mesh(14, .semibold))
                .foregroundColor(theme.onSurface)
                .lineLimit(2)
                .frame(height: 38, alignment: .topLeading)

            Text(gift.description)
                .font(.mesh(11))
                .foregroundColor(theme.onSurfaceVariant)
                .lineLimit(2)
                .frame(height: 30, alignment: .topLeading)

            Button(action: {
                guard !isRedeemed else { return }
                if canBuy {
                    stars -= gift.cost
                    redeemed.insert(gift.id)
                    alertText = "«\(gift.title)» добавлен в ваши подарки"
                } else {
                    alertText = "Недостаточно звёзд: нужно ещё \(gift.cost - stars)"
                }
            }) {
                Text(isRedeemed ? "Получено" : canBuy ? "Обменять" : "Мало звёзд")
                    .font(.mesh(12, .semibold))
                    .foregroundColor(isRedeemed ? theme.success : canBuy ? theme.onPrimary : theme.onSurfaceVariant)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 9)
                    .background(isRedeemed ? theme.successContainer : canBuy ? theme.primary : theme.surfaceContainerHigh)
                    .clipShape(PillShape())
            }
            .buttonStyle(.plain)
            .disabled(isRedeemed)
        }
        .padding(14)
        .background(theme.surfaceContainerLow)
        .clipShape(ExpressiveCardShape(radius: 20))
    }
}
