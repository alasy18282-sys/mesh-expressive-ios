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
//    • типографика SF Pro, чёткая иерархия, без «rounded» везде
//    • акцент — приглушённая школьная синяя ручка, не кричащий цвет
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
    // Бумага дневника — тёплая офф-вайт, не чисто белая
    let paper = Color(hex: 0xF6F4EE)
    let surface = Color(hex: 0xFFFFFF)
    let surfaceSoft = Color(hex: 0xEFEDE4)

    // Чернила — основной и вторичный текст
    let ink = Color(hex: 0x21211F)
    let inkSoft = Color(hex: 0x6E6E6E)
    let inkMuted = Color(hex: 0x9A9A92)

    // Рамки и разделители — сдержанные, без резких контрастов
    let border = Color(hex: 0xDDD9CE)
    let divider = Color(hex: 0xE7E3D8)

    // Акцент — школьная синяя ручка (приглушённая, не неоновая)
    let accent = Color(hex: 0x2E5A88)
    let accentSoft = Color(hex: 0xE6EEF5)
    let accentText = Color(hex: 0xFFFFFF)

    // Семантические цвета — реалистичные, не ядовитые
    let success = Color(hex: 0x3F7E4A)
    let successSoft = Color(hex: 0xE9F1EA)
    let warning = Color(hex: 0xA8590E)
    let warningSoft = Color(hex: 0xFBF0E0)
    let error = Color(hex: 0xA93226)
    let errorSoft = Color(hex: 0xF7E6E4)

    static let light = MeshPalette()
}

// MARK: - Совместимость со старыми именами цветов

// Новый дизайн использует бумагу/чернила/акцент. Старые имена (primary, onSurface и т.д.)
// оставлены как алиасы, чтобы экраны не требовали полной переписки и сразу получили чистый вид.
extension AppTheme {
    var primary: Color { accent }
    var onPrimary: Color { accentText }
    var primaryContainer: Color { accentSoft }
    var onPrimaryContainer: Color { ink }

    var secondary: Color { accent }
    var onSecondary: Color { accentText }
    var secondaryContainer: Color { accentSoft }
    var onSecondaryContainer: Color { ink }

    var tertiary: Color { accent }
    var onTertiary: Color { accentText }
    var tertiaryContainer: Color { accentSoft }
    var onTertiaryContainer: Color { ink }

    var surface: Color { paper }
    var onSurface: Color { ink }
    var surfaceVariant: Color { surfaceSoft }
    var onSurfaceVariant: Color { inkSoft }

    var surfaceContainerLowest: Color { surface }
    var surfaceContainerLow: Color { surfaceSoft }
    var surfaceContainer: Color { surfaceSoft }
    var surfaceContainerHigh: Color { surfaceSoft }
    var surfaceContainerHighest: Color { surfaceSoft }

    var outline: Color { border }
    var outlineVariant: Color { divider }

    var error: Color { error }
    var onError: Color { accentText }
    var errorContainer: Color { errorSoft }
    var onErrorContainer: Color { ink }

    var success: Color { success }
    var successContainer: Color { successSoft }

    var warning: Color { warning }
    var warningContainer: Color { warningSoft }

    var info: Color { accent }
    var infoContainer: Color { accentSoft }

    var gold: Color { warning }
    var goldContainer: Color { warningSoft }

    var moskvenok: Color { accent }
    var moskvenokContainer: Color { accentSoft }

    /// Акцентный градиент шапок — убран (не в стиле дневника). Возвращает чистый акцент.
    var headerGradient: Color { accent }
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

    var paper: Color { l.paper }
    var surface: Color { l.surface }
    var surfaceSoft: Color { l.surfaceSoft }
    var ink: Color { l.ink }
    var inkSoft: Color { l.inkSoft }
    var inkMuted: Color { l.inkMuted }
    var border: Color { l.border }
    var divider: Color { l.divider }
    var accent: Color { l.accent }
    var accentSoft: Color { l.accentSoft }
    var accentText: Color { l.accentText }
    var success: Color { l.success }
    var successSoft: Color { l.successSoft }
    var warning: Color { l.warning }
    var warningSoft: Color { l.warningSoft }
    var error: Color { l.error }
    var errorSoft: Color { l.errorSoft }

    func applyAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(paper)
        appearance.titleTextAttributes = [.foregroundColor: UIColor(ink)]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor(ink)]
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance

        let tab = UITabBarAppearance()
        tab.configureWithOpaqueBackground()
        tab.backgroundColor = UIColor(surface)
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
