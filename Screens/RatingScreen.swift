//
//  RatingScreen.swift
//  MeshExpressive
//
//  Рейтинг успеваемости — порт RatingScreen.kt.
//

import SwiftUI

struct RatingScreen: View {
    @EnvironmentObject var theme: AppTheme
    @State private var period = 0

    private let periods = ["За год", "За полугодие", "За месяц"]

    private var myPlace: Int {
        DemoData.rating.first { $0.isMe }?.place ?? 3
    }

    var body: some View {
        ScreenScaffold(title: "Рейтинг", subtitle: "9 «Б» · успеваемость", showBack: true) {
            HStack(spacing: 8) {
                ForEach(0..<periods.count, id: \.self) { index in
                    MeshChip(title: periods[index], selected: period == index) {
                        withAnimation(.easeInOut(duration: 0.2)) { period = index }
                    }
                }
                Spacer()
            }

            podium

            MeshCard(padding: 8) {
                VStack(spacing: 0) {
                    ForEach(Array(DemoData.rating.enumerated()), id: \.element.id) { index, row in
                        HStack(spacing: 12) {
                            Text("\(row.place)")
                                .font(.mesh(13, .bold, rounded: true))
                                .foregroundColor(row.place <= 3 ? theme.gold : theme.onSurfaceVariant)
                                .frame(width: 26)

                            AvatarView(initials: initials(row.name),
                                       size: 38)
                                .background(row.isMe ? theme.primary : theme.secondary)

                            VStack(alignment: .leading, spacing: 2) {
                                Text(row.name)
                                    .font(.mesh(14, .semibold))
                                    .foregroundColor(theme.onSurface)
                                Text(row.place <= 3 ? "Призёр рейтинга" : "Ученик 9 «Б»")
                                    .font(.mesh(10))
                                    .foregroundColor(theme.onSurfaceVariant)
                            }

                            Spacer()

                            Text(String(format: "%.2f", row.score).replacingOccurrences(of: ".", with: ","))
                                .font(.mesh(15, .bold, rounded: true))
                                .foregroundColor(row.isMe ? theme.primary : theme.onSurface)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 9)
                        .background(row.isMe ? theme.primaryContainer.opacity(0.45) : Color.clear)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        if index < DemoData.rating.count - 1 {
                            DividerLine().padding(.leading, 84)
                        }
                    }
                }
            }

            MeshCard(background: theme.primaryContainer.opacity(0.6)) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .foregroundColor(theme.primary)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Ваше место: \(myPlace) из \(DemoData.rating.count)")
                            .font(.mesh(14, .semibold))
                            .foregroundColor(theme.onPrimaryContainer)
                        Text("До второго места не хватает 0,26 балла. Закройте две пятёрки с весом ×2, чтобы подняться.")
                            .font(.mesh(12))
                            .foregroundColor(theme.onSurface)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }

    private var podium: some View {
        HStack(alignment: .bottom, spacing: 10) {
            podiumColumn(place: 2, height: 96, color: theme.info)
            podiumColumn(place: 1, height: 124, color: theme.gold)
            podiumColumn(place: 3, height: 78, color: theme.tertiary)
        }
        .frame(maxWidth: .infinity)
    }

    private func podiumColumn(place: Int, height: CGFloat, color: Color) -> some View {
        let row = DemoData.rating.first { $0.place == place }
        return VStack(spacing: 8) {
            AvatarView(initials: initials(row?.name ?? ""), size: place == 1 ? 56 : 46)
            Text(row?.name.split(separator: " ").first.map(String.init) ?? "")
                .font(.mesh(11, .semibold))
                .foregroundColor(theme.onSurface)
                .lineLimit(1)
            VStack(spacing: 2) {
                Text("\(place)")
                    .font(.mesh(20, .bold, rounded: true))
                    .foregroundColor(.white)
                Text(String(format: "%.2f", row?.score ?? 0).replacingOccurrences(of: ".", with: ","))
                    .font(.mesh(10, .medium))
                    .foregroundColor(.white.opacity(0.85))
            }
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .background(color)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }

    private func initials(_ name: String) -> String {
        let parts = name.split(separator: " ")
        let first = parts.first?.first.map(String.init) ?? "?"
        let last = parts.count > 1 ? (parts.last?.first.map(String.init) ?? "") : ""
        return (first + last).uppercased()
    }
}
