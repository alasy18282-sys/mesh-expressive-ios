//
//  EventsScreen.swift
//  MeshExpressive
//
//  Лента событий — порт EventsFeedScreen.kt.
//

import SwiftUI

struct EventsScreen: View {
    @EnvironmentObject var theme: AppTheme
    @State private var category = 0
    @State private var selected: EventItem?

    private let categories = ["Все", "Наука", "Творчество", "Спорт", "Экскурсия"]

    private var items: [EventItem] {
        if category == 0 { return DemoData.events }
        return DemoData.events.filter { $0.category == categories[category] }
    }

    var body: some View {
        ScreenScaffold(title: "Лента событий", subtitle: "Школа и город", showBack: true) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(0..<categories.count, id: \.self) { index in
                        MeshChip(title: categories[index], selected: category == index) {
                            withAnimation(.easeInOut(duration: 0.2)) { category = index }
                        }
                    }
                }
            }

            if items.isEmpty {
                EmptyStateView(icon: "calendar.badge.exclamationmark", title: "Событий нет",
                               message: "В этой категории пока ничего не запланировано")
            } else {
                VStack(spacing: 12) {
                    ForEach(items) { event in
                        Button(action: { selected = event }) {
                            eventCard(event)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .sheet(item: $selected) { event in
            EventDetailView(event: event)
                .environmentObject(theme)
        }
    }

    private func eventCard(_ event: EventItem) -> some View {
        MeshCard(padding: 0) {
            VStack(alignment: .leading, spacing: 0) {
                ZStack(alignment: .bottomLeading) {
                    LinearGradient(colors: [DemoData.tint(event.tintIndex, theme),
                                            DemoData.tint(event.tintIndex, theme).opacity(0.55)],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                        .frame(height: 110)
                    Image(systemName: event.icon)
                        .font(.mesh(40, .semibold))
                        .foregroundColor(.white.opacity(0.35))
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .padding(.trailing, 20)
                        .padding(.bottom, 16)
                    Text(event.category)
                        .font(.mesh(10, .bold))
                        .foregroundColor(DemoData.tint(event.tintIndex, theme))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.white)
                        .clipShape(PillShape())
                        .padding(14)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(event.title)
                        .font(.mesh(16, .bold, rounded: true))
                        .foregroundColor(theme.onSurface)
                        .fixedSize(horizontal: false, vertical: true)

                    HStack(spacing: 14) {
                        Label(event.date, systemImage: "calendar")
                        Label(event.time, systemImage: "clock")
                        Label(event.place, systemImage: "mappin.and.ellipse")
                    }
                    .font(.mesh(11))
                    .foregroundColor(theme.onSurfaceVariant)
                    .lineLimit(1)

                    Text(event.description)
                        .font(.mesh(12))
                        .foregroundColor(theme.onSurfaceVariant)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(14)
            }
        }
    }
}

// MARK: - Детали события

struct EventDetailView: View {
    @EnvironmentObject var theme: AppTheme
    @Environment(\.presentationMode) var presentationMode
    let event: EventItem
    @State private var registered = false

    var body: some View {
        ZStack(alignment: .top) {
            theme.surface.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    IconCircleButton(icon: "xmark", size: 40) {
                        presentationMode.wrappedValue.dismiss()
                    }
                    Spacer()
                    Text("Событие")
                        .font(.mesh(17, .semibold, rounded: true))
                        .foregroundColor(theme.onSurface)
                    Spacer()
                    Color.clear.frame(width: 40, height: 40)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        ZStack {
                            LinearGradient(colors: [DemoData.tint(event.tintIndex, theme),
                                                    DemoData.tint(event.tintIndex, theme).opacity(0.5)],
                                           startPoint: .topLeading, endPoint: .bottomTrailing)
                            Image(systemName: event.icon)
                                .font(.mesh(52, .semibold))
                                .foregroundColor(.white.opacity(0.9))
                        }
                        .frame(height: 170)
                        .clipShape(ExpressiveCardShape(radius: 26))
                        .padding(.top, 8)

                        VStack(alignment: .leading, spacing: 8) {
                            Text(event.title)
                                .font(.mesh(23, .bold, rounded: true))
                                .foregroundColor(theme.onSurface)
                            HStack(spacing: 8) {
                                Text(event.category)
                                    .font(.mesh(11, .semibold))
                                    .foregroundColor(DemoData.tint(event.tintIndex, theme))
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 3)
                                    .background(DemoData.tint(event.tintIndex, theme).opacity(0.14))
                                    .clipShape(PillShape())
                                Spacer()
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)

                        MeshCard {
                            VStack(spacing: 14) {
                                detailRow(icon: "calendar", title: "Дата", value: event.date)
                                DividerLine()
                                detailRow(icon: "clock", title: "Время", value: event.time)
                                DividerLine()
                                detailRow(icon: "mappin.and.ellipse", title: "Место", value: event.place)
                            }
                        }

                        MeshCard {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Описание")
                                    .font(.mesh(14, .semibold))
                                    .foregroundColor(theme.onSurface)
                                Text(event.description)
                                    .font(.mesh(13))
                                    .foregroundColor(theme.onSurfaceVariant)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }

                        FilledButton(title: registered ? "Вы записаны" : "Записаться",
                                     icon: registered ? "checkmark.circle.fill" : "plus.circle.fill",
                                     action: { registered = true })

                        Spacer(minLength: 20)
                    }
                    .padding(.horizontal, 16)
                }
            }
        }
    }

    private func detailRow(icon: String, title: String, value: String) -> some View {
        HStack(spacing: 12) {
            IconTile(icon: icon, tint: DemoData.tint(event.tintIndex, theme), size: 38)
            Text(title)
                .font(.mesh(13))
                .foregroundColor(theme.onSurfaceVariant)
            Spacer()
            Text(value)
                .font(.mesh(13, .semibold))
                .foregroundColor(theme.onSurface)
        }
    }
}
