//
//  Theme.swift
//  MeshExpressive
//
//  Дневник МЭШ — дизайн-система.
//
//  Направление: честный школьный дневник. Бумага, чернила, аккуратность.
//
//  Правила (без ии-слипа):
//    • нет фиолетовых градиентов, бликов и свечения
//    • нет эмодзи-ярликов и shouty-копи
//    • равномерная 8-pt сетка интервалов
//    • типографика SF Pro, чёткая иерархия
//    • акцент — приглушённая школьная синяя ручка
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

struct MeshPalette {
    // Акцент — школьная синяя ручка (приглушённая, не неоновая)
    let accent = Color(hex: 0x2E5A88)
    let accentSoft = Color(hex: 0xE6EEF5)
    let accentText = Color(hex: 0xFFFFFF)

    // Бумага дневника — тёплая офф-вайт, не чисто белая
    let paper = Color(hex: 0xF6F4EE)
    let surface = Color(hex: 0xFFFFFF)
    let surfaceSoft = Color(hex: 0xEFEDE4)

    // Чернила
    let ink = Color(hex: 0x21211F)
    let inkSoft = Color(hex: 0x6E6E6E)
    let inkMuted = Color(hex: 0x9A9A92)

    // Рамки и разделители
    let border = Color(hex: 0xDDD9CE)
    let divider = Color(hex: 0xE7E3D8)

    // Семантические — реалистичные, не ядовитые
    let success = Color(hex: 0x3F7E4A)
    let successSoft = Color(hex: 0xE9F1EA)
    let warning = Color(hex: 0xA8590E)
    let warningSoft = Color(hex: 0xFBF0E0)
    let error = Color(hex: 0xA93226)
    let errorSoft = Color(hex: 0xF7E6E4)

    static let light = MeshPalette()
}

final class AppTheme: ObservableObject {
    static let shared = AppTheme()

    @Published var isDark: Bool = false {
        didSet { UserDefaults.standard.set(isDark, forKey: "mesh.theme.dark") }
    }

    private init() {
        isDark = UserDefaults.standard.bool(forKey: "mesh.theme.dark")
    }

    private var l: MeshPalette { MeshPalette.light }

    // Акцент
    var accent: Color { l.accent }
    var accentSoft: Color { l.accentSoft }
    var accentText: Color { l.accentText }
    var primary: Color { l.accent }
    var onPrimary: Color { l.accentText }
    var primaryContainer: Color { l.accentSoft }
    var onPrimaryContainer: Color { l.ink }

    // Вторичные (сдержанные)
    var secondary: Color { l.inkSoft }
    var onSecondary: Color { l.accentText }
    var secondaryContainer: Color { l.surfaceSoft }
    var onSecondaryContainer: Color { l.ink }

    // Третичные (предметные оттенки)
    var tertiary: Color { Color(hex: 0x3E7C6B) }
    var onTertiary: Color { l.accentText }
    var tertiaryContainer: Color { l.accentSoft }
    var onTertiaryContainer: Color { l.ink }

    // Фон и поверхности
    var surface: Color { l.paper }
    var onSurface: Color { l.ink }
    var surfaceVariant: Color { l.surfaceSoft }
    var onSurfaceVariant: Color { l.inkSoft }

    var surfaceContainerLowest: Color { l.surface }
    var surfaceContainerLow: Color { l.surfaceSoft }
    var surfaceContainer: Color { l.surfaceSoft }
    var surfaceContainerHigh: Color { l.surfaceSoft }
    var surfaceContainerHighest: Color { l.divider }

    // Рамки
    var outline: Color { l.border }
    var outlineVariant: Color { l.divider }

    // Семантические
    var error: Color { l.error }
    var onError: Color { l.accentText }
    var errorContainer: Color { l.errorSoft }
    var onErrorContainer: Color { l.ink }

    var success: Color { l.success }
    var successContainer: Color { l.successSoft }

    var warning: Color { l.warning }
    var warningContainer: Color { l.warningSoft }

    var info: Color { l.accent }
    var infoContainer: Color { l.accentSoft }

    var gold: Color { l.warning }
    var goldContainer: Color { l.warningSoft }

    var moskvenok: Color { l.accent }
    var moskvenokContainer: Color { l.accentSoft }

    // Цвет оценки по значению (как в Android ScoreGreen/Blue/Orange/Red)
    func scoreColor(_ value: Int) -> Color {
        switch value {
        case 5: return l.success
        case 4: return l.accent
        case 3: return l.warning
        default: return l.error
        }
    }

    func scoreContainer(_ value: Int) -> Color {
        switch value {
        case 5: return l.successSoft
        case 4: return l.accentSoft
        case 3: return l.warningSoft
        default: return l.errorSoft
        }
    }

    func applyAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(l.paper)
        appearance.titleTextAttributes = [.foregroundColor: UIColor(l.ink)]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor(l.ink)]
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance

        let tab = UITabBarAppearance()
        tab.configureWithOpaqueBackground()
        tab.backgroundColor = UIColor(l.surface)
        UITabBar.appearance().standardAppearance = tab
        if #available(iOS 15.0, *) {
            UITabBar.appearance().scrollEdgeAppearance = tab
        }
    }
}

// MARK: - Типографика

extension Font {
    static func school(_ size: CGFloat, _ weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    /// Алиас для совместимости со старыми экранами.
    static func mesh(_ size: CGFloat, _ weight: Font.Weight = .regular, rounded: Bool = false) -> Font {
        .system(size: size, weight: weight, design: .default)
    }
}
