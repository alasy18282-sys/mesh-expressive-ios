//
//  Theme.swift
//  MeshExpressive
//
//  Дневник МЭШ — дизайн-система.
//
//  Направление: Сферум + Liquid Glass (iOS 26).
//  • Фиолетовый акцент #8742EE — единственный семантический цвет
//  • Капсульные кнопки, округление 9999px
//  • Глубина через прозрачность и цветовые блоки — БЕЗ теней
//  • Типографика VK Sans-стиль (system, веса 400/500/600)
//  • Фон холста #FBFAFC, материалы — матовое стекло
//

import SwiftUI
import UIKit

extension Color {
    init(hex: UInt32, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}

struct SferumPalette {
    // --- Токены сферум.ru ---
    let link = Color(hex: 0x8742EE)      // первичный акцент / CTA
    let canvas = Color(hex: 0xFBFAFC)    // фон страницы (почти белый)
    let accent1 = Color(hex: 0x312740)   // тёмный фиолет (декоративный)
    let accent2 = Color(hex: 0x3F3B4A)   // угольный (декоративный)
    let accent3 = Color(hex: 0x766C8B)   // приглушённый фиолет (декоративный)
    let neutral1 = Color(hex: 0x000000)  // чистый чёрный (текст)

    // --- Поверхности (светлая тема) ---
    let surface = Color(hex: 0xF3F3F4)       // поверхность
    let surfaceRaised = Color(hex: 0xEAEAEB) // приподнятая поверхность
    let text = Color(hex: 0x111111)          // чистый чёрный (текст)
    let textMuted = Color(hex: 0x636363)
    let border = Color(hex: 0xDFDEE0)

    // --- Жидкое стекло / матовые материалы ---
    let glassBg = Color.white.opacity(0.55)      // базовое стекло
    let glassPurple = Color(hex: 0x8742EE).opacity(0.08) // фиолетовое стекло
    let glassBorder = Color.white.opacity(0.5)

    static let light = SferumPalette()
}

final class AppTheme: ObservableObject {
    static let shared = AppTheme()

    @Published var isDark: Bool = false {
        didSet { UserDefaults.standard.set(isDark, forKey: "mesh.theme.dark") }
    }

    private init() {
        isDark = UserDefaults.standard.bool(forKey: "mesh.theme.dark")
    }

    private var l: SferumPalette { SferumPalette.light }

    // Акцент (семантический цвет — только фиолетовый)
    var accent: Color { l.link }
    var accentSoft: Color { l.link.opacity(0.05) }
    var accentText: Color { l.link }
    var primary: Color { l.link }
    var onPrimary: Color { l.neutral1 }
    var primaryContainer: Color { l.link.opacity(0.05) }
    var onPrimaryContainer: Color { l.link }

    // Вторичные (нейтральные, без семантики)
    var secondary: Color { l.accent3 }
    var onSecondary: Color { l.neutral1 }
    var secondaryContainer: Color { l.surface }
    var onSecondaryContainer: Color { l.text }

    // Третичные (декоративные)
    var tertiary: Color { l.accent2 }
    var onTertiary: Color { l.neutral1 }
    var tertiaryContainer: Color { l.accent2.opacity(0.06) }
    var onTertiaryContainer: Color { l.text }

    // Фон и поверхности
    var surface: Color { l.canvas }
    var onSurface: Color { l.neutral1 }
    var surfaceVariant: Color { l.surface }
    var onSurfaceVariant: Color { l.textMuted }

    var surfaceContainerLowest: Color { l.canvas }
    var surfaceContainerLow: Color { l.surface }
    var surfaceContainer: Color { l.surfaceRaised }
    var surfaceContainerHigh: Color { l.surfaceRaised }
    var surfaceContainerHighest: Color { l.border }

    // Рамки
    var outline: Color { l.border }
    var outlineVariant: Color { l.border.opacity(0.5) }

    // Семантические цвета — СФЕРУМ НЕ ИСПОЛЬЗУЕТ их. Оставлены как алиасы на фиолет,
    // чтобы экраны собирались, но в интерфейсе не светились красным/зелёным.
    var error: Color { l.link }
    var onError: Color { l.canvas }
    var errorContainer: Color { l.link.opacity(0.05) }
    var onErrorContainer: Color { l.link }

    var success: Color { l.link }
    var successContainer: Color { l.link.opacity(0.05) }

    var warning: Color { l.link }
    var warningContainer: Color { l.link.opacity(0.05) }

    var info: Color { l.link }
    var infoContainer: Color { l.link.opacity(0.05) }

    var gold: Color { l.link }
    var goldContainer: Color { l.link.opacity(0.05) }

    var moskvenok: Color { l.link }
    var moskvenokContainer: Color { l.link.opacity(0.05) }

    /// Жидкое стекло — базовый материал карточки (матовое стекло с фиолетовым отливом).
    var glass: some ShapeStyle {
        Color.white.opacity(0.6)
    }

    /// Цвет оценки — сферум не вводит семантику оценок, возвращаем фиолет.
    func scoreColor(_ value: Int) -> Color { l.link }
    func scoreContainer(_ value: Int) -> Color { l.link.opacity(0.05) }

    func applyAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = UIColor.clear
        appearance.titleTextAttributes = [.foregroundColor: UIColor(l.neutral1)]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor(l.neutral1)]
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance

        let tab = UITabBarAppearance()
        tab.configureWithTransparentBackground()
        tab.backgroundColor = UIColor.clear
        UITabBar.appearance().standardAppearance = tab
        if #available(iOS 15.0, *) {
            UITabBar.appearance().scrollEdgeAppearance = tab
        }
    }
}

// MARK: - Типографика (VK Sans-стиль)

extension Font {
    static func vk(_ size: CGFloat, _ weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    /// Алиас для совместимости со старыми экранами.
    static func mesh(_ size: CGFloat, _ weight: Font.Weight = .regular, rounded: Bool = false) -> Font {
        .system(size: size, weight: weight, design: .default)
    }
}

// MARK: - Жидкое стекло (Liquid Glass)

struct GlassCard<Content: View>: View {
    var padding: CGFloat = 20
    @ViewBuilder let content: Content

    init(padding: CGFloat = 20, @ViewBuilder content: () -> Content) {
        self.padding = padding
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
                    .stroke(Color.white.opacity(0.5), lineWidth: 1)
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
