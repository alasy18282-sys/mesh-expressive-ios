//
//  Components.swift
//  MeshExpressive
//
//  Переиспользуемые компоненты.
//
//  Правила:
//    • нет градиентов, бликов, свечений, больших теней
//    • карточки — белая бумага с тонкой рамкой, скругление 14
//    • кнопки — сплошная или обводка акцентом, без теней
//    • интервалы по 8-pt сетке
//    • иконки — только SF Symbols, без эмодзи
//

import SwiftUI

// MARK: - Формы (обратная совместимость)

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

// MARK: - Карточка

struct MeshCard<Content: View>: View {
    var padding: CGFloat = 16
    var background: Color? = nil
    var borderColor: Color? = nil
    @ViewBuilder let content: Content

    init(padding: CGFloat = 16,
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
            .background(background ?? Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(borderColor ?? Color(hex: 0xDDD9CE), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

// MARK: - Кнопки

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
                        .progressViewStyle(CircularProgressViewStyle(tint: Color.white))
                        .scaleEffect(0.85)
                } else if let icon = icon {
                    Image(systemName: icon)
                        .font(.school(17, .semibold))
                }
                Text(isLoading ? "Подождите…" : title)
                    .font(.school(17, .semibold))
            }
            .foregroundColor(Color.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color(hex: 0x2E5A88))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(isLoading)
    }
}

struct OutlinedButton: View {
    let title: String
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.school(16, .semibold))
                }
                Text(title)
                    .font(.school(16, .semibold))
            }
            .foregroundColor(Color(hex: 0x2E5A88))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(Color(hex: 0x2E5A88), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

struct TextButton: View {
    let title: String
    var color: Color? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.school(14, .semibold))
                .foregroundColor(color ?? Color(hex: 0x6E6E6E))
                .padding(.vertical, 6)
        }
        .buttonStyle(.plain)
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
                .font(.school(size * 0.42, .semibold))
                .foregroundColor(tint ?? Color(hex: 0x6E6E6E))
                .frame(width: size, height: size)
                .background(Color.white)
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color(hex: 0xDDD9CE), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Чипы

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
                        .font(.school(12, .semibold))
                }
                Text(title)
                    .font(.school(13, .medium))
                    .lineLimit(1)
            }
            .foregroundColor(selected ? Color.white : Color(hex: 0x6E6E6E))
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(selected ? (tint ?? Color(hex: 0x2E5A88)) : Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .stroke(selected ? Color.clear : Color(hex: 0xDDD9CE), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Плитки

struct StatTile: View {
    let icon: String
    let value: String
    let caption: String
    var tint: Color? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .font(.school(17, .semibold))
                .foregroundColor(tint ?? Color(hex: 0x2E5A88))
                .frame(width: 36, height: 36)
                .background((tint ?? Color(hex: 0x2E5A88)).opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            Text(value)
                .font(.school(21, .bold))
                .foregroundColor(Color(hex: 0x21211F))
            Text(caption)
                .font(.school(12))
                .foregroundColor(Color(hex: 0x6E6E6E))
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color(hex: 0xEFEDE4))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color(hex: 0xDDD9CE), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

struct ProgressRow: View {
    let title: String
    let value: Double
    var caption: String? = nil
    var tint: Color? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.school(13, .medium))
                    .foregroundColor(Color(hex: 0x21211F))
                Spacer()
                Text(caption ?? "\(Int(value * 100))%")
                    .font(.school(13, .semibold))
                    .foregroundColor(tint ?? Color(hex: 0x2E5A88))
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color(hex: 0xE7E3D8))
                    Capsule()
                        .fill(tint ?? Color(hex: 0x2E5A88))
                        .frame(width: max(4, geo.size.width * CGFloat(min(max(value, 0), 1))))
                }
            }
            .frame(height: 7)
        }
    }
}

// MARK: - Строки списка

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
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.school(17, .semibold))
                .foregroundColor(tint ?? Color(hex: 0x2E5A88))
                .frame(width: 42, height: 42)
                .background((tint ?? Color(hex: 0x2E5A88)).opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.school(15, .semibold))
                    .foregroundColor(Color(hex: 0x21211F))
                    .multilineTextAlignment(.leading)
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.school(12))
                        .foregroundColor(Color(hex: 0x6E6E6E))
                        .lineLimit(1)
                }
            }

            Spacer(minLength: 8)

            if let trailing = trailing {
                Text(trailing)
                    .font(.school(13, .semibold))
                    .foregroundColor(Color(hex: 0x6E6E6E))
            }
            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.school(13, .semibold))
                    .foregroundColor(Color(hex: 0x9A9A92))
            }
        }
        .padding(.vertical, 12)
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
                    .font(.school(19, .bold))
                    .foregroundColor(Color(hex: 0x21211F))
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.school(13))
                        .foregroundColor(Color(hex: 0x6E6E6E))
                }
            }
            Spacer()
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(.school(13, .semibold))
                        .foregroundColor(Color(hex: 0x2E5A88))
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
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.school(44))
                .foregroundColor(Color(hex: 0x9A9A92))
            Text(title)
                .font(.school(17, .semibold))
                .foregroundColor(Color(hex: 0x21211F))
            Text(message)
                .font(.school(13))
                .foregroundColor(Color(hex: 0x6E6E6E))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
        .padding(.horizontal, 24)
        .background(Color(hex: 0xEFEDE4))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color(hex: 0xDDD9CE), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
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
            Color(hex: 0xF6F4EE).ignoresSafeArea()

            VStack(spacing: 0) {
                HStack(alignment: .center, spacing: 12) {
                    if showBack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.school(17, .semibold))
                                .foregroundColor(Color(hex: 0x21211F))
                                .frame(width: 44, height: 44)
                                .background(Color.white)
                                .clipShape(Circle())
                                .overlay(
                                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                                        .stroke(Color(hex: 0xDDD9CE), lineWidth: 1)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text(title)
                            .font(.school(24, .bold))
                            .foregroundColor(Color(hex: 0x21211F))
                            .lineLimit(1)
                            .minimumScaleFactor(0.75)
                        if let subtitle = subtitle {
                            Text(subtitle)
                                .font(.school(13))
                                .foregroundColor(Color(hex: 0x6E6E6E))
                                .lineLimit(1)
                        }
                    }
                    Spacer()
                    if let trailing = trailing {
                        trailing
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 14)
                .padding(.bottom, 14)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        content
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
                }
            }
        }
    }
}

// MARK: - Прочее

struct DividerLine: View {
    var body: some View {
        Rectangle()
            .fill(Color(hex: 0xE7E3D8))
            .frame(height: 1)
    }
}

struct AvatarView: View {
    let initials: String
    var size: CGFloat = 44

    var body: some View {
        Text(initials)
            .font(.school(size * 0.38, .bold))
            .foregroundColor(Color.white)
            .frame(width: size, height: size)
            .background(Color(hex: 0x2E5A88))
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
                .font(.school(17, .semibold))
                .foregroundColor(Color(hex: 0x2E5A88))
                .frame(width: 42, height: 42)
                .background(Color(hex: 0x2E5A88).opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.school(15, .semibold))
                    .foregroundColor(Color(hex: 0x21211F))
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.school(12))
                        .foregroundColor(Color(hex: 0x6E6E6E))
                }
            }
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .toggleStyle(SwitchToggleStyle(tint: Color(hex: 0x2E5A88)))
        }
        .padding(.vertical, 10)
    }
}

/// Цветная плитка-иконка для хабов.
struct IconTile: View {
    let icon: String
    let tint: Color
    var size: CGFloat = 44

    var body: some View {
        Image(systemName: icon)
            .font(.school(size * 0.42, .semibold))
            .foregroundColor(tint)
            .frame(width: size, height: size)
            .background(tint.opacity(0.10))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.28, style: .continuous))
    }
}

struct ScoreBadge: View {
    let value: Int
    var size: CGFloat = 36

    var body: some View {
        Text("\(value)")
            .font(.school(size * 0.5, .bold))
            .foregroundColor(scoreColor(value))
            .frame(width: size, height: size)
            .background(scoreContainer(value))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.3, style: .continuous))
    }

    private func scoreColor(_ value: Int) -> Color {
        switch value {
        case 5: return Color(hex: 0x3F7E4A)
        case 4: return Color(hex: 0x2E5A88)
        case 3: return Color(hex: 0xA8590E)
        default: return Color(hex: 0xA93226)
        }
    }

    private func scoreContainer(_ value: Int) -> Color {
        switch value {
        case 5: return Color(hex: 0xE9F1EA)
        case 4: return Color(hex: 0xE6EEF5)
        case 3: return Color(hex: 0xFBF0E0)
        default: return Color(hex: 0xF7E6E4)
        }
    }
}

struct CountBadge: View {
    let text: String
    var color: Color? = nil

    var body: some View {
        Text(text)
            .font(.school(12, .bold))
            .foregroundColor(color ?? Color.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(color ?? Color(hex: 0xA93226))
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}
