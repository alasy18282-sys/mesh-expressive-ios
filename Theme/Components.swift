//
//  Components.swift
//  MeshExpressive
//
//  Переиспользуемые компоненты.
//
//  Правила (Сферум + Liquid Glass):
//    • капсульные кнопки (округление 9999px), высота ~56px
//    • фон кнопки rgba(135, 66, 238, 0.05), текст фиолетовый
//    • глубина через прозрачность и цвет — БЕЗ теней
//    • карточки — матовое стекло, острые углы (rounded.none)
//    • нет градиентов, бликов, свечений, эмодзи
//    • интервалы по 4px сетке
//

import SwiftUI

// MARK: - Формы (совместимость со старыми экранами)

struct ExpressiveCardShape: Shape {
    var radius: CGFloat = 14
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

struct MeshCard<Content: View>: View {
    var padding: CGFloat = 20
    var background: Color? = nil
    var borderColor: Color? = nil
    @ViewBuilder let content: Content

    init(padding: CGFloat = 20,
         background: Color? = nil,
         borderColor: Color? = nil,
         @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.background = background
        self.borderColor = borderColor
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                ZStack {
                    Color.white.opacity(0.62)          // матовое стекло
                    Color(hex: 0x8742EE).opacity(0.04) // фиолетовый отлив (Сферум)
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: 0, style: .continuous)
                    .stroke(borderColor ?? Color.white.opacity(0.5), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 0, style: .continuous))
            .background(
                RoundedRectangle(cornerRadius: 0, style: .continuous)
                    .fill(Color.white.opacity(0.55))
                    .blur(radius: 12, opaque: false)
            )
            .compositingGroup()
    }
}

// MARK: - Капсульная кнопка (основная)

struct FilledButton: View {
    let title: String
    var icon: String? = nil
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: Color(hex: 0x8742EE)))
                        .scaleEffect(0.85)
                } else if let icon = icon {
                    Image(systemName: icon)
                        .font(.vk(16, .semibold))
                }
                Text(isLoading ? "Открываю…" : title)
                    .font(.vk(14, .semibold))
            }
            .foregroundColor(Color(hex: 0x8742EE))
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color(hex: 0x8742EE).opacity(0.05))
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .disabled(isLoading)
    }
}

// MARK: - Капсульная кнопка (обводка)

struct OutlinedButton: View {
    let title: String
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.vk(16, .semibold))
                }
                Text(title)
                    .font(.vk(14, .semibold))
            }
            .foregroundColor(Color(hex: 0x8742EE))
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .overlay(
                Capsule()
                    .stroke(Color(hex: 0x8742EE), lineWidth: 1)
            )
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Текстовая кнопка

struct TextButton: View {
    let title: String
    var color: Color? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.vk(14, .semibold))
                .foregroundColor(color ?? Color(hex: 0x8742EE))
                .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Чип

struct MeshChip: View {
    let title: String
    var icon: String? = nil
    var selected: Bool = false
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.vk(12, .semibold))
                }
                Text(title)
                    .font(.vk(13, .medium))
                    .lineLimit(1)
            }
            .foregroundColor(selected ? Color.white : Color(hex: 0x8742EE))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(selected ? Color(hex: 0x8742EE) : Color.white.opacity(0.5))
            .overlay(
                Capsule()
                    .stroke(selected ? Color.clear : Color(hex: 0xDFDEE0), lineWidth: 1)
            )
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Плитка статистики

struct StatTile: View {
    let icon: String
    let value: String
    let caption: String
    var tint: Color? = nil

    var body: some View {
        let tileTint = tint ?? Color(hex: 0x8742EE)
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon)
                .font(.vk(18, .semibold))
                .foregroundColor(tileTint)
                .frame(width: 36, height: 36)
                .background(tileTint.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            Text(value)
                .font(.vk(22, .bold))
                .foregroundColor(Color(hex: 0x111111))
            Text(caption)
                .font(.vk(13))
                .foregroundColor(Color(hex: 0x636363))
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color(hex: 0xF3F3F4))
        .overlay(
            RoundedRectangle(cornerRadius: 0, style: .continuous)
                .stroke(Color(hex: 0xDFDEE0), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 0, style: .continuous))
    }
}

// MARK: - Строка прогресса

struct ProgressRow: View {
    let title: String
    let value: Double
    var caption: String? = nil
    var tint: Color? = nil

    var body: some View {
        let rowTint = tint ?? Color(hex: 0x8742EE)
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(title)
                    .font(.vk(13, .medium))
                    .foregroundColor(Color(hex: 0x111111))
                Spacer()
                Text(caption ?? "\(Int(value * 100))%")
                    .font(.vk(13, .semibold))
                    .foregroundColor(rowTint)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color(hex: 0xDFDEE0))
                    Capsule()
                        .fill(rowTint)
                        .frame(width: max(4, geo.size.width * CGFloat(min(max(value, 0), 1))))
                }
            }
            .frame(height: 6)
        }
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
        let rowTint = tint ?? Color(hex: 0x8742EE)
        return HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.vk(17, .semibold))
                .foregroundColor(rowTint)
                .frame(width: 42, height: 42)
                .background(rowTint.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.vk(15, .semibold))
                    .foregroundColor(Color(hex: 0x111111))
                    .multilineTextAlignment(.leading)
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.vk(13))
                        .foregroundColor(Color(hex: 0x636363))
                        .lineLimit(1)
                }
            }

            Spacer(minLength: 8)

            if let trailing = trailing {
                Text(trailing)
                    .font(.vk(13, .semibold))
                    .foregroundColor(Color(hex: 0x636363))
            }
            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.vk(13, .semibold))
                    .foregroundColor(Color(hex: 0x766C8B))
            }
        }
        .padding(.vertical, 14)
        .contentShape(Rectangle())
    }
}

// MARK: - Заголовок раздела

struct SectionHeader: View {
    let title: String
    var subtitle: String? = nil
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.vk(20, .semibold))
                    .foregroundColor(Color(hex: 0x111111))
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.vk(14))
                        .foregroundColor(Color(hex: 0x636363))
                }
            }
            Spacer()
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(.vk(13, .semibold))
                        .foregroundColor(Color(hex: 0x8742EE))
                }
                .buttonStyle(.plain)
            }
        }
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
                .font(.vk(48))
                .foregroundColor(Color(hex: 0x766C8B))
            Text(title)
                .font(.vk(18, .semibold))
                .foregroundColor(Color(hex: 0x111111))
            Text(message)
                .font(.vk(15))
                .foregroundColor(Color(hex: 0x636363))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
        .padding(.horizontal, 24)
        .background(Color(hex: 0xF3F3F4))
        .overlay(
            RoundedRectangle(cornerRadius: 0, style: .continuous)
                .stroke(Color(hex: 0xDFDEE0), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 0, style: .continuous))
    }
}

// MARK: - Шапка экрана

struct ScreenScaffold<Content: View>: View {
    let title: String
    var subtitle: String? = nil
    var showBack: Bool = false
    var trailing: AnyView? = nil
    @Environment(\.presentationMode) var presentationMode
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
        ZStack(alignment: .top) {
            Color(hex: 0xFBFAFC).ignoresSafeArea()

            VStack(spacing: 0) {
                HStack(alignment: .center, spacing: 12) {
                    if showBack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.vk(17, .semibold))
                                .foregroundColor(Color(hex: 0x111111))
                                .frame(width: 44, height: 44)
                                .background(Color.white.opacity(0.6))
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.white.opacity(0.5), lineWidth: 1)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text(title)
                            .font(.vk(26, .semibold))
                            .foregroundColor(Color(hex: 0x111111))
                            .lineLimit(1)
                            .minimumScaleFactor(0.75)
                        if let subtitle = subtitle {
                            Text(subtitle)
                                .font(.vk(14))
                                .foregroundColor(Color(hex: 0x636363))
                                .lineLimit(1)
                        }
                    }
                    Spacer()
                    if let trailing = trailing {
                        trailing
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 16)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        content
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 32)
                }
            }
        }
    }
}

// MARK: - Прочее

struct DividerLine: View {
    var body: some View {
        Rectangle()
            .fill(Color(hex: 0xDFDEE0))
            .frame(height: 1)
    }
}

struct AvatarView: View {
    let initials: String
    var size: CGFloat = 44

    var body: some View {
        Text(initials)
            .font(.vk(size * 0.4, .bold))
            .foregroundColor(Color.white)
            .frame(width: size, height: size)
            .background(Color(hex: 0x8742EE))
            .clipShape(Circle())
    }
}

struct ToggleRow: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.vk(17, .semibold))
                .foregroundColor(Color(hex: 0x8742EE))
                .frame(width: 42, height: 42)
                .background(Color(hex: 0x8742EE).opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.vk(15, .semibold))
                    .foregroundColor(Color(hex: 0x111111))
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.vk(13))
                        .foregroundColor(Color(hex: 0x636363))
                }
            }
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .toggleStyle(SwitchToggleStyle(tint: Color(hex: 0x8742EE)))
        }
        .padding(.vertical, 12)
    }
}

/// Цветная плитка-иконка для хабов.
struct IconTile: View {
    let icon: String
    let tint: Color
    var size: CGFloat = 44

    var body: some View {
        Image(systemName: icon)
            .font(.vk(size * 0.42, .semibold))
            .foregroundColor(tint)
            .frame(width: size, height: size)
            .background(tint.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.28, style: .continuous))
    }
}

struct ScoreBadge: View {
    let value: Int
    var size: CGFloat = 36

    var body: some View {
        Text("\(value)")
            .font(.vk(size * 0.5, .bold))
            .foregroundColor(Color(hex: 0x8742EE))
            .frame(width: size, height: size)
            .background(Color(hex: 0x8742EE).opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.3, style: .continuous))
    }
}

struct CountBadge: View {
    let text: String
    var color: Color? = nil

    var body: some View {
        Text(text)
            .font(.vk(12, .bold))
            .foregroundColor(color ?? Color.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(color ?? Color(hex: 0x8742EE))
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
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
                .font(.vk(size * 0.42, .semibold))
                .foregroundColor(tint ?? Color(hex: 0x636363))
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
