//
//  Components.swift
//  MeshExpressive
//
//  Компоненты минималистичного тёмного интерфейса «Google Pixel».
//  Капсульные кнопки, плоские карточки, большая типографика — без градиентов и теней.
//

import SwiftUI

// MARK: - Формы (совместимость со старыми экранами)

struct ExpressiveCardShape: Shape {
    var radius: CGFloat = 24
    func path(in rect: CGRect) -> Path {
        RoundedRectangle(cornerRadius: radius, style: .continuous).path(in: rect)
    }
}

struct PillShape: Shape {
    func path(in rect: CGRect) -> Path {
        Capsule().path(in: rect)
    }
}

struct SmallPillShape: Shape {
    func path(in rect: CGRect) -> Path {
        RoundedRectangle(cornerRadius: 10, style: .continuous).path(in: rect)
    }
}

// MARK: - Карточка (с параметром background для совместимости)

struct MeshCard<Content: View>: View {
    var padding: CGFloat = 20
    var background: Color? = nil
    var cornerRadius: CGFloat = 24
    @ViewBuilder let content: Content

    init(padding: CGFloat = 20,
         background: Color? = nil,
         cornerRadius: CGFloat = 24,
         @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.background = background
        self.cornerRadius = cornerRadius
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(background ?? Color(hex: 0x1C1C1C))
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }
}

// MARK: - Чип (MeshChip — совместимость со старыми экранами)

struct MeshChip: View {
    let title: String
    var icon: String? = nil
    var selected: Bool = false
    var tint: Color? = nil
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.pixel(12, .semibold))
                }
                Text(title)
                    .font(.pixel(13, .medium))
                    .lineLimit(1)
            }
            .foregroundColor(selected ? Color.white : (tint ?? theme.onSurfaceVariant))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(selected ? (tint ?? theme.primary) : Color(hex: 0x2A2A2A))
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    @EnvironmentObject var theme: AppTheme
}

// MARK: - Капсульная кнопка-фильтр (как «1 четверть»)

struct PillChip: View {
    let title: String
    var selected: Bool = false
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.pixel(15, .medium))
                .foregroundColor(selected ? Color(hex: 0x2A241E) : Color(hex: 0xB0B0B0))
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(selected ? Color(hex: 0xE8D5B8) : Color(hex: 0x2A2A2A))
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Капсульная кнопка действия (снизу фильтров)

struct ActionPill: View {
    let title: String
    var selected: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.pixel(14, .medium))
                .foregroundColor(selected ? Color(hex: 0x2A241E) : Color.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(selected ? Color(hex: 0xE8D5B8) : Color(hex: 0x2A2A2A))
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Строка предмета с оценкой (как «Алгебра · Итог: 5»)

struct SubjectRow: View {
    let name: String
    let subtitle: String
    let grade: String
    let average: String?
    var hasGrade: Bool = true

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Text(name)
                    .font(.pixel(20, .semibold))
                    .foregroundColor(.white)
                Spacer()
                if hasGrade {
                    Text(grade)
                        .font(.pixel(15, .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 7)
                        .background(Color(hex: 0x1B5E20))
                        .clipShape(Capsule())
                }
            }
            HStack(spacing: 4) {
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 6, height: 6)
                Text(subtitle)
                    .font(.pixel(13))
                    .foregroundColor(Color(hex: 0xB0B0B0))
            }
            if let avg = average {
                HStack(spacing: 4) {
                    Circle()
                        .fill(Color.white.opacity(0.08))
                        .frame(width: 6, height: 6)
                    Text(avg)
                        .font(.pixel(16, .bold))
                        .foregroundColor(.white)
                }
                .padding(.top, 4)
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(hex: 0x1C1C1C))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

// MARK: - Строка урока расписания

struct LessonRow: View {
    let number: String
    let time: String
    let room: String
    let subject: String
    let homework: String?
    let grade: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                ZStack {
                    Circle()
                        .fill(Color(hex: 0x333333))
                        .frame(width: 32, height: 32)
                    Text(number)
                        .font(.pixel(15, .bold))
                        .foregroundColor(.white)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(time)
                        .font(.pixel(15, .medium))
                        .foregroundColor(.white)
                    Text(room)
                        .font(.pixel(13))
                        .foregroundColor(Color(hex: 0xB0B0B0))
                }
                Spacer()
                if let grade = grade {
                    Text(grade)
                        .font(.pixel(13, .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color(hex: 0x3A3A3A))
                        .clipShape(Capsule())
                }
            }
            Text(subject)
                .font(.pixel(20, .semibold))
                .foregroundColor(.white)
                .padding(.top, 4)
            if let hw = homework {
                HStack(spacing: 4) {
                    Circle()
                        .fill(Color.white.opacity(0.08))
                        .frame(width: 6, height: 6)
                    Text(hw)
                        .font(.pixel(13))
                        .foregroundColor(Color(hex: 0xB0B0B0))
                }
                .padding(.top, 6)
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(hex: 0x1C1C1C))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

// MARK: - Заголовок раздела

struct SectionHeader: View {
    let title: String
    var subtitle: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.pixel(22, .bold))
                .foregroundColor(.white)
            if let subtitle = subtitle {
                Text(subtitle)
                    .font(.pixel(13))
                    .foregroundColor(Color(hex: 0xB0B0B0))
            }
        }
    }
}

// MARK: - Верхняя навигация (гамбургер + заголовок + AC-значок)

struct TopBar: View {
    let title: String
    var showMenu: Bool = true
    var showAC: Bool = true

    var body: some View {
        HStack {
            if showMenu {
                Button(action: {}) {
                    Image(systemName: "line.horizontal.3")
                        .font(.pixel(22, .medium))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                }
                .buttonStyle(.plain)
            }
            Spacer()
            Text(title)
                .font(.pixel(24, .bold))
                .foregroundColor(.white)
            Spacer()
            if showAC {
                Text("AC")
                    .font(.pixel(15, .bold))
                    .foregroundColor(Color(hex: 0xC49A6C))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(
                        Capsule()
                            .stroke(Color(hex: 0xC49A6C), lineWidth: 1.5)
                    )
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .padding(.bottom, 16)
    }
}

// MARK: - Шапка экрана (совместимость со старыми экранами)

struct ScreenScaffold<Content: View>: View {
    @EnvironmentObject var theme: AppTheme
    let title: String
    var subtitle: String? = nil
    var showBack: Bool = false
    var trailing: AnyView? = nil
    @ViewBuilder let content: Content

    init(title: String,
         subtitle: String? = nil,
         showBack: Bool = false,
         trailing: AnyView? = nil,
         @ViewBuilder content: () -> Content) {
        self.title = title
        self.subtitle = subtitle
        self.showBack = showBack
        self.trailing = trailing
        self.content = content()
    }

    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()

            VStack(spacing: 0) {
                TopBar(title: title, showMenu: showBack, showAC: false)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        content
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 100)
                }
            }
        }
    }
}

// MARK: - День недели (расписание)

struct DayChip: View {
    let day: String
    let number: Int
    var selected: Bool = false

    var body: some View {
        Button(action: {}) {
            VStack(spacing: 4) {
                Text(day)
                    .font(.pixel(13, .medium))
                    .foregroundColor(selected ? Color(hex: 0x2A241E) : Color.white)
                Text("\(number)")
                    .font(.pixel(15, .bold))
                    .foregroundColor(selected ? Color(hex: 0x2A241E) : Color.white)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(selected ? Color(hex: 0xC49A6C).opacity(0.35) : Color(hex: 0x2A2A2A))
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Нижняя навигация (как на скриншотах)

enum BottomTab: Int, CaseIterable, Identifiable {
    case home, calendar, tasks, stars

    var id: Int { rawValue }

    var icon: String {
        switch self {
        case .home: return "house"
        case .calendar: return "calendar"
        case .tasks: return "list.bullet"
        case .stars: return "star"
        }
    }

    var title: String {
        switch self {
        case .home: return "Главная"
        case .calendar: return "Расписание"
        case .tasks: return "Задания"
        case .stars: return "Оценки"
        }
    }

    var image: Image {
        switch self {
        case .home: return Image(systemName: "house")
        case .calendar: return Image(systemName: "calendar")
        case .tasks: return Image(systemName: "list.bullet")
        case .stars: return Image(systemName: "star")
        }
    }
}

struct BottomNavBar: View {
    @EnvironmentObject var theme: AppTheme
    var onSelect: (BottomTab) -> Void = { _ in }

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(BottomTab.allCases.enumerated()), id: \.element.id) { _, tab in
                Button(action: {
                    theme.selectedTab = tab
                    onSelect(tab)
                }) {
                    VStack(spacing: 6) {
                        tab.image
                            .font(.pixel(20, .medium))
                            .foregroundColor(theme.selectedTab == tab ? .white : Color(hex: 0x707070))
                        if theme.selectedTab == tab {
                            Text(tab.title)
                                .font(.pixel(12, .medium))
                                .foregroundColor(.white)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        theme.selectedTab == tab ? Color(hex: 0x9A6B48).opacity(0.55) : Color.clear
                    )
                    .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(
            Capsule()
                .fill(Color(hex: 0x1C1C1C))
                .shadow(color: Color.black.opacity(0.35), radius: 20, x: 0, y: 10)
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 24)
    }
}

// MARK: - Кружок-чекбокс (домашнее задание)

struct CheckCircle: View {
    let isOn: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .stroke(isOn ? Color(hex: 0xC49A6C) : Color.white.opacity(0.25), lineWidth: 2)
                    .frame(width: 24, height: 24)
                if isOn {
                    Image(systemName: "checkmark")
                        .font(.pixel(13, .bold))
                        .foregroundColor(Color(hex: 0xC49A6C))
                }
            }
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Разделитель

struct DividerLine: View {
    var body: some View {
        Rectangle()
            .fill(Color(hex: 0x333333))
            .frame(height: 1)
    }
}

// MARK: - Аватарка

struct AvatarView: View {
    let initials: String
    var size: CGFloat = 44

    var body: some View {
        Text(initials)
            .font(.pixel(size * 0.4, .bold))
            .foregroundColor(Color.white)
            .frame(width: size, height: size)
            .background(Color(hex: 0xC49A6C))
            .clipShape(Circle())
    }
}

// MARK: - Строка списка

struct ListRow: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    var trailing: String? = nil
    var tint: Color? = nil
    var showChevron: Bool = true
    var action: (() -> Void)? = nil

    var body: some View {
        Group {
            if let action = action {
                Button(action: action) { content }
                    .buttonStyle(.plain)
            } else {
                content
            }
        }
    }

    private var content: some View {
        let rowTint = tint ?? Color(hex: 0xC49A6C)
        return HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.pixel(17, .semibold))
                .foregroundColor(rowTint)
                .frame(width: 42, height: 42)
                .background(rowTint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.pixel(15, .semibold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.leading)
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.pixel(13))
                        .foregroundColor(Color(hex: 0xB0B0B0))
                        .lineLimit(1)
                }
            }
            Spacer(minLength: 8)
            if let trailing = trailing {
                Text(trailing)
                    .font(.pixel(13, .semibold))
                    .foregroundColor(Color(hex: 0xB0B0B0))
            }
            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.pixel(13, .semibold))
                    .foregroundColor(Color(hex: 0x766C8B))
            }
        }
        .padding(.vertical, 14)
        .contentShape(Rectangle())
    }
}

// MARK: - Плитка-иконка

struct IconTile: View {
    let icon: String
    let tint: Color
    var size: CGFloat = 44

    var body: some View {
        Image(systemName: icon)
            .font(.pixel(size * 0.42, .semibold))
            .foregroundColor(tint)
            .frame(width: size, height: size)
            .background(tint.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.28, style: .continuous))
    }
}

// MARK: - Бейдж оценки

struct ScoreBadge: View {
    let value: Int
    var size: CGFloat = 36

    var body: some View {
        Text("\(value)")
            .font(.pixel(size * 0.5, .bold))
            .foregroundColor(Color(hex: 0xC49A6C))
            .frame(width: size, height: size)
            .background(Color(hex: 0xC49A6C).opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.3, style: .continuous))
    }
}

// MARK: - Кружочек-таймбейдж

struct CountBadge: View {
    let text: String
    var color: Color? = nil

    var body: some View {
        Text(text)
            .font(.pixel(12, .bold))
            .foregroundColor(color ?? Color.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(color ?? Color(hex: 0xC49A6C))
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

// MARK: - Пустое состояние

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.pixel(48))
                .foregroundColor(Color(hex: 0x766C8B))
            Text(title)
                .font(.pixel(18, .semibold))
                .foregroundColor(.white)
            Text(message)
                .font(.pixel(15))
                .foregroundColor(Color(hex: 0xB0B0B0))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
        .padding(.horizontal, 24)
        .background(Color(hex: 0xF3F3F4))
        .overlay(
            RoundedRectangle(cornerRadius: 0, style: .continuous)
                .stroke(Color(hex: 0x333333), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 0, style: .continuous))
    }
}

// MARK: - Переключатель

struct ToggleRow: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.pixel(17, .semibold))
                .foregroundColor(Color(hex: 0xC49A6C))
                .frame(width: 42, height: 42)
                .background(Color(hex: 0xC49A6C).opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.pixel(15, .semibold))
                    .foregroundColor(.white)
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.pixel(13))
                        .foregroundColor(Color(hex: 0xB0B0B0))
                }
            }
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .toggleStyle(SwitchToggleStyle(tint: Color(hex: 0xC49A6C)))
        }
        .padding(.vertical, 12)
    }
}

// MARK: - Круглая иконк-кнопка

struct IconCircleButton: View {
    let icon: String
    var tint: Color? = nil
    var size: CGFloat = 44
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.pixel(size * 0.42, .semibold))
                .foregroundColor(tint ?? Color(hex: 0xB0B0B0))
                .frame(width: size, height: size)
                .background(Color.white.opacity(0.6))
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color.white.opacity(0.5), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
