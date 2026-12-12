//
//  Theme.swift
//  MeshExpressive
//
//  Минималистичный тёмный дизайн «Google Pixel» (Material 3 dark).
//  Точное повторение интерфейса из скриншотов пользователя.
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

struct PixelPalette {
    // Фон — почти чёрный (как на скриншотах)
    let background = Color(hex: 0x121212)
    // Поверхность карточек — чуть светлее фона
    let surface = Color(hex: 0x1C1C1C)
    // Вторичная поверхность (выделенные дни, фильтры)
    let surfaceVariant = Color(hex: 0x2A2A2A)
    // Акцент — золотисто-коричневый как на референсе (Сферум/пиксель)
    let accent = Color(hex: 0xC49A6C)
    let accentSoft = Color(hex: 0xE8D5B8)
    let accentText = Color(hex: 0xFFFFFF)
    let primary = Color(hex: 0xC49A6C)
    let primaryContainer = Color(hex: 0x3A2E20)
    let onPrimary = Color(hex: 0xFFFFFF)
    let onPrimaryContainer = Color(hex: 0xF5E6D3)

    // Текст
    let inkSoft = Color(hex: 0xB0B0B0)
    let onSurface = Color(hex: 0xFFFFFF)
    let onSurfaceVariant = Color(hex: 0xB0B0B0)
    let onSurfaceMuted = Color(hex: 0x707070)

    // Семантика оценок — зелёный как на скриншотах
    let success = Color(hex: 0x4CAF50)
    let successContainer = Color(hex: 0x1B5E20)
    let successSoft = Color(hex: 0x2E7D32)

    // Предупреждение / ошибка / декоративные
    let warning = Color(hex: 0xE8D5B8)
    let warningSoft = Color(hex: 0x3A2E20)
    let error = Color(hex: 0xC49A6C)
    let errorSoft = Color(hex: 0xE8D5B8)

    // Границы / разделители
    let outline = Color(hex: 0x333333)
    let divider = Color(hex: 0x333333)

    static let light = PixelPalette()
}

final class AppTheme: ObservableObject {
    static let shared = AppTheme()

    @Published var isDark: Bool = false {
        didSet { UserDefaults.standard.set(isDark, forKey: "mesh.theme.dark") }
    }

    private init() {
        isDark = UserDefaults.standard.bool(forKey: "mesh.theme.dark")
    }

    private var l: PixelPalette { PixelPalette.light }

    var background: Color { l.background }
    var surface: Color { l.surface }
    var surfaceVariant: Color { l.surfaceVariant }
    var primary: Color { l.primary }
    var primaryContainer: Color { l.primaryContainer }
    var onPrimary: Color { l.onPrimary }
    var onPrimaryContainer: Color { l.onPrimaryContainer }
    var onSurface: Color { l.onSurface }
    var onSurfaceVariant: Color { l.onSurfaceVariant }
    var onSurfaceMuted: Color { l.onSurfaceMuted }
    var success: Color { l.success }
    var successContainer: Color { l.successContainer }
    var successSoft: Color { l.successSoft }
    var outline: Color { l.outline }

    // Акцент (семантический цвет — только фиолетовый)
    var accent: Color { l.accent }
    var accentSoft: Color { l.accentSoft }
    var accentText: Color { l.accentText }
    var secondary: Color { l.inkSoft }
    var warning: Color { l.warning }
    var warningContainer: Color { l.warningSoft }
    var error: Color { l.error }
    var errorContainer: Color { l.errorSoft }
    var info: Color { l.accent }
    var infoContainer: Color { l.accentSoft }
    var gold: Color { l.warning }
    var goldContainer: Color { l.warningSoft }
    var moskvenok: Color { l.accent }
    var moskvenokContainer: Color { l.accentSoft }

    // Поверхности контейнеров (совместимость)
    var surfaceContainerLowest: Color { l.background }
    var surfaceContainerLow: Color { l.surfaceVariant }
    var surfaceContainer: Color { l.surfaceVariant }
    var surfaceContainerHigh: Color { l.surfaceVariant }
    var surfaceContainerHighest: Color { l.divider }

    // Координатор выбранной вкладки нижней навигации
    @Published var selectedTab: BottomTab = .home

    // Цвет оценки (зелёный как на фото, остальные — приглушённые)
    func scoreColor(_ value: Int) -> Color {
        switch value {
        case 5: return l.success
        case 4: return l.primary
        case 3: return l.onSurfaceVariant
        default: return l.outline
        }
    }

    func scoreContainer(_ value: Int) -> Color {
        switch value {
        case 5: return l.successContainer
        case 4: return l.primaryContainer
        case 3: return l.surfaceVariant
        default: return l.surfaceVariant
        }
    }

    func applyAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = UIColor.clear
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance

        let tab = UITabBarAppearance()
        tab.configureWithTransparentBackground()
        UITabBar.appearance().standardAppearance = tab
        if #available(iOS 15.0, *) {
            UITabBar.appearance().scrollEdgeAppearance = tab
        }
    }
}

// MARK: - Типографика

extension Font {
    static func pixel(_ size: CGFloat, _ weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }
    static func mesh(_ size: CGFloat, _ weight: Font.Weight = .regular, rounded: Bool = false) -> Font {
        .system(size: size, weight: weight, design: .default)
    }
}
