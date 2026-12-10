//
//  CirclesScreen.swift
//  MeshExpressive
//
//  Кружки и секции — порт CirclesScreen.kt.
//

import SwiftUI

struct CirclesScreen: View {
    @EnvironmentObject var theme: AppTheme
    @State private var enrolled: Set<String> = ["cl1", "cl2", "cl5"]
    @State private var category = 0

    private let categories = ["Все", "Техническое", "Творческое", "Спортивное", "Наука"]

    private var items: [Circle] {
        if category == 0 { return DemoData.circles }
        return DemoData.circles.filter { $0.category == categories[category] }
    }

    var body: some View {
        ScreenScaffold(title: "Кружки и секции", subtitle: "Дополнительное образование", showBack: true) {
            HStack(spacing: 12) {
                StatTile(icon: "checkmark.seal.fill", value: "\(enrolled.count)", caption: "Записан(а)", tint: theme.success)
                StatTile(icon: "clock.fill", value: "4 ч", caption: "В неделю", tint: theme.info)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(0..<categories.count, id: \.self) { index in
                        MeshChip(title: categories[index], selected: category == index) {
                            withAnimation(.easeInOut(duration: 0.2)) { category = index }
                        }
                    }
                }
            }

            VStack(spacing: 12) {
                ForEach(items) { circle in
                    circleCard(circle)
                }
            }
        }
    }

    private func circleCard(_ circle: Circle) -> some View {
        let isOn = enrolled.contains(circle.id)
        return MeshCard(padding: 14) {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    IconTile(icon: circle.icon, tint: theme.tertiary, size: 46)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(circle.name)
                            .font(.mesh(16, .semibold))
                            .foregroundColor(theme.onSurface)
                        Text(circle.category)
                            .font(.mesh(11, .semibold))
                            .foregroundColor(theme.tertiary)
                    }
                    Spacer()
                    if isOn {
                        Text("Записан")
                            .font(.mesh(11, .semibold))
                            .foregroundColor(theme.success)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 4)
                            .background(theme.successContainer)
                            .clipShape(PillShape())
                    }
                }

                HStack(spacing: 14) {
                    Label(circle.schedule, systemImage: "clock")
                    Label(circle.place, systemImage: "mappin.and.ellipse")
                }
                .font(.mesh(12))
                .foregroundColor(theme.onSurfaceVariant)
                .lineLimit(1)

                Button(action: {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        if isOn { enrolled.remove(circle.id) } else { enrolled.insert(circle.id) }
                    }
                }) {
                    Text(isOn ? "Отменить запись" : "Записаться")
                        .font(.mesh(14, .semibold))
                        .foregroundColor(isOn ? theme.error : theme.onPrimary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 11)
                        .background(isOn ? theme.errorContainer.opacity(0.7) : theme.primary)
                        .clipShape(PillShape())
                }
                .buttonStyle(.plain)
            }
        }
    }
}
