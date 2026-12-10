//
//  Components.swift
//  MeshExpressive
//
//  Переиспользуемые компоненты Material Design 3.
//

import SwiftUI

// MARK: - Формы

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
        RoundedRectangle(cornerRadius: 12, style: .continuous).path(in: rect)
    }
}

// MARK: - Карточки

struct MeshCard<Content: View>: View {
    @EnvironmentObject var theme: AppTheme
    var padding: CGFloat
    var background: Color?
    let content: Content

    init(padding: CGFloat = 16, background: Color? = nil, @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.background = background
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(background ?? theme.surfaceContainer)
            .clipShape(ExpressiveCardShape(radius: 24))
    }
}

struct SectionHeader: View {
    @EnvironmentObject var theme: AppTheme
    let title: String
    var subtitle: String? = nil
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.mesh(20, .bold, rounded: true))
                    .foregroundColor(theme.onSurface)
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.mesh(13))
                        .foregroundColor(theme.onSurfaceVariant)
                }
            }
            Spacer()
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(.mesh(14, .semibold))
                        .foregroundColor(theme.primary)
                }
            }
        }
    }
}

// MARK: - Кнопки

struct FilledButton: View {
    @EnvironmentObject var theme: AppTheme
    let title: String
    var icon: String? = nil
    var isLoading: Bool = false
    var enabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: theme.onPrimary))
                } else if let icon = icon {
                    Image(systemName: icon)
                        .font(.mesh(17, .semibold))
                }
                Text(isLoading ? "Подождите..." : title)
                    .font(.mesh(17, .semibold, rounded: true))
            }
            .foregroundColor(theme.onPrimary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(enabled ? theme.primary : theme.onSurfaceVariant.opacity(0.35))
            .clipShape(PillShape())
            .shadow(color: enabled ? theme.primary.opacity(0.28) : .clear, radius: 12, x: 0, y: 6)
        }
        .buttonStyle(.plain)
        .disabled(!enabled || isLoading)
    }
}

struct OutlinedButton: View {
    @EnvironmentObject var theme: AppTheme
    let title: String
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.mesh(16, .semibold))
                }
                Text(title)
                    .font(.mesh(16, .semibold, rounded: true))
            }
            .foregroundColor(theme.primary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(theme.surfaceContainerLowest)
            .overlay(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .stroke(theme.outlineVariant, lineWidth: 1)
            )
            .clipShape(PillShape())
        }
        .buttonStyle(.plain)
    }
}

struct IconCircleButton: View {
    @EnvironmentObject var theme: AppTheme
    let icon: String
    var tint: Color? = nil
    var size: CGFloat = 44
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.mesh(size * 0.42, .semibold))
                .foregroundColor(tint ?? theme.onPrimaryContainer)
                .frame(width: size, height: size)
                .background(theme.primaryContainer.opacity(0.9))
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Чипы и бейджи

struct MeshChip: View {
    @EnvironmentObject var theme: AppTheme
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
                        .font(.mesh(12, .semibold))
                }
                Text(title)
                    .font(.mesh(14, .medium))
                    .lineLimit(1)
            }
            .foregroundColor(selected ? theme.onPrimary : (tint ?? theme.onSurfaceVariant))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(selected ? (tint ?? theme.primary) : theme.surfaceContainerHigh)
            .clipShape(PillShape())
        }
        .buttonStyle(.plain)
    }
}

struct ScoreBadge: View {
    @EnvironmentObject var theme: AppTheme
    let value: Int
    var size: CGFloat = 40

    var body: some View {
        Text("\(value)")
            .font(.mesh(size * 0.5, .bold, rounded: true))
            .foregroundColor(theme.scoreColor(value))
            .frame(width: size, height: size)
            .background(theme.scoreContainer(value))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.32, style: .continuous))
    }
}

struct CountBadge: View {
    @EnvironmentObject var theme: AppTheme
    let text: String
    var color: Color? = nil

    var body: some View {
        Text(text)
            .font(.mesh(12, .bold))
            .foregroundColor(color ?? theme.onPrimary)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(color == nil ? theme.error : theme.errorContainer.opacity(0.5))
            .clipShape(PillShape())
    }
}

// MARK: - Статистика

struct StatTile: View {
    @EnvironmentObject var theme: AppTheme
    let icon: String
    let value: String
    let caption: String
    var tint: Color? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .font(.mesh(18, .semibold))
                .foregroundColor(tint ?? theme.primary)
                .frame(width: 36, height: 36)
                .background((tint ?? theme.primary).opacity(0.14))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            Text(value)
                .font(.mesh(24, .bold, rounded: true))
                .foregroundColor(theme.onSurface)
            Text(caption)
                .font(.mesh(12))
                .foregroundColor(theme.onSurfaceVariant)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(theme.surfaceContainerLow)
        .clipShape(ExpressiveCardShape(radius: 20))
    }
}

struct ProgressRow: View {
    @EnvironmentObject var theme: AppTheme
    let title: String
    let value: Double
    var caption: String? = nil
    var tint: Color? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            HStack {
                Text(title)
                    .font(.mesh(14, .medium))
                    .foregroundColor(theme.onSurface)
                Spacer()
                Text(caption ?? "\(Int(value * 100))%")
                    .font(.mesh(13, .semibold))
                    .foregroundColor(tint ?? theme.primary)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(theme.surfaceContainerHighest)
                    Capsule()
                        .fill(tint ?? theme.primary)
                        .frame(width: max(4, geo.size.width * CGFloat(min(max(value, 0), 1))))
                }
            }
            .frame(height: 8)
        }
    }
}

// MARK: - Строки списков

struct ListRow: View {
    @EnvironmentObject var theme: AppTheme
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
                .font(.mesh(17, .semibold))
                .foregroundColor(tint ?? theme.primary)
                .frame(width: 42, height: 42)
                .background((tint ?? theme.primary).opacity(0.13))
                .clipShape(RoundedRectangle(cornerRadius: 13, style: .continuous))

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.mesh(15, .semibold))
                    .foregroundColor(theme.onSurface)
                    .multilineTextAlignment(.leading)
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.mesh(12))
                        .foregroundColor(theme.onSurfaceVariant)
                        .lineLimit(1)
                }
            }

            Spacer(minLength: 8)

            if let trailing = trailing {
                Text(trailing)
                    .font(.mesh(13, .semibold))
                    .foregroundColor(theme.onSurfaceVariant)
            }
            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.mesh(13, .semibold))
                    .foregroundColor(theme.outline)
            }
        }
        .padding(.vertical, 10)
        .contentShape(Rectangle())
    }
}

struct EmptyStateView: View {
    @EnvironmentObject var theme: AppTheme
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.mesh(44))
                .foregroundColor(theme.primary.opacity(0.55))
            Text(title)
                .font(.mesh(17, .semibold, rounded: true))
                .foregroundColor(theme.onSurface)
            Text(message)
                .font(.mesh(13))
                .foregroundColor(theme.onSurfaceVariant)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
        .padding(.horizontal, 24)
        .background(theme.surfaceContainerLow)
        .clipShape(ExpressiveCardShape(radius: 24))
    }
}

// MARK: - Шапка экрана

struct ScreenScaffold<Content: View>: View {
    @EnvironmentObject var theme: AppTheme
    let title: String
    var subtitle: String?
    var showBack: Bool
    var trailing: AnyView?
    @Environment(\.presentationMode) var presentationMode
    let content: Content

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
            theme.surface.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack(alignment: .center, spacing: 12) {
                    if showBack {
                        IconCircleButton(icon: "chevron.left", size: 40) {
                            presentationMode.wrappedValue.dismiss()
                        }
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text(title)
                            .font(.mesh(26, .bold, rounded: true))
                            .foregroundColor(theme.onSurface)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                        if let subtitle = subtitle {
                            Text(subtitle)
                                .font(.mesh(13))
                                .foregroundColor(theme.onSurfaceVariant)
                                .lineLimit(1)
                        }
                    }
                    Spacer()
                    if let trailing = trailing {
                        trailing
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 12)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        content
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 32)
                }
            }
        }
    }
}

// MARK: - Прочее

struct DividerLine: View {
    @EnvironmentObject var theme: AppTheme
    var body: some View {
        Rectangle()
            .fill(theme.outlineVariant.opacity(0.5))
            .frame(height: 1)
    }
}

struct AvatarView: View {
    @EnvironmentObject var theme: AppTheme
    let initials: String
    var size: CGFloat = 46

    var body: some View {
        Text(initials)
            .font(.mesh(size * 0.36, .bold, rounded: true))
            .foregroundColor(theme.onPrimary)
            .frame(width: size, height: size)
            .background(theme.primary)
            .clipShape(Circle())
    }
}

struct ToggleRow: View {
    @EnvironmentObject var theme: AppTheme
    let icon: String
    let title: String
    var subtitle: String? = nil
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.mesh(17, .semibold))
                .foregroundColor(theme.primary)
                .frame(width: 42, height: 42)
                .background(theme.primary.opacity(0.13))
                .clipShape(RoundedRectangle(cornerRadius: 13, style: .continuous))
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.mesh(15, .semibold))
                    .foregroundColor(theme.onSurface)
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.mesh(12))
                        .foregroundColor(theme.onSurfaceVariant)
                }
            }
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .toggleStyle(SwitchToggleStyle(tint: theme.primary))
        }
        .padding(.vertical, 8)
    }
}

/// Цветная плитка-иконка для хабов.
struct IconTile: View {
    let icon: String
    let tint: Color
    var size: CGFloat = 46

    var body: some View {
        Image(systemName: icon)
            .font(.mesh(size * 0.4, .semibold))
            .foregroundColor(tint)
            .frame(width: size, height: size)
            .background(tint.opacity(0.14))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.32, style: .continuous))
    }
}
