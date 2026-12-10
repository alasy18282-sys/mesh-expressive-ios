//
//  Theme.swift
//  MeshExpressive
//
//  Дизайн-система Material Design 3, перенесена с Android mesh_expressive.
//  Все цвета заданы в коде — приложение не зависит от Asset Catalog.
//

import SwiftUI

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
    // Light — из Color.kt Android
    let primary = Color(hex: 0x6750A4)
    let onPrimary = Color(hex: 0xFFFFFF)
    let primaryContainer = Color(hex: 0xEADDFF)
    let onPrimaryContainer = Color(hex: 0x21005D)

    let secondary = Color(hex: 0x625B71)
    let onSecondary = Color(hex: 0xFFFFFF)
    let secondaryContainer = Color(hex: 0xE8DEF8)
    let onSecondaryContainer = Color(hex: 0x1D192B)

    let tertiary = Color(hex: 0x7D5260)
    let onTertiary = Color(hex: 0xFFFFFF)
    let tertiaryContainer = Color(hex: 0xFFD8E4)
    let onTertiaryContainer = Color(hex: 0x31111D)

    let surface = Color(hex: 0xFEF7FF)
    let onSurface = Color(hex: 0x1D1B20)
    let surfaceVariant = Color(hex: 0xE7E0EC)
    let onSurfaceVariant = Color(hex: 0x49454F)

    let surfaceContainerLowest = Color(hex: 0xFFFFFF)
    let surfaceContainerLow = Color(hex: 0xF7F2FA)
    let surfaceContainer = Color(hex: 0xF3EDF7)
    let surfaceContainerHigh = Color(hex: 0xECE6F0)
    let surfaceContainerHighest = Color(hex: 0xE6E0E9)

    let outline = Color(hex: 0x79747E)
    let outlineVariant = Color(hex: 0xCAC4D0)

    let error = Color(hex: 0xB3261E)
    let onError = Color(hex: 0xFFFFFF)
    let errorContainer = Color(hex: 0xF9DEDC)
    let onErrorContainer = Color(hex: 0x410E0B)

    let success = Color(hex: 0x2E7D32)
    let successContainer = Color(hex: 0xE8F5E9)
    let warning = Color(hex: 0xE65100)
    let warningContainer = Color(hex: 0xFFF3E0)
    let info = Color(hex: 0x1565C0)
    let infoContainer = Color(hex: 0xE3F2FD)
    let gold = Color(hex: 0xFFB300)
    let goldContainer = Color(hex: 0xFFF8E1)
    let moskvenok = Color(hex: 0x0288D1)
    let moskvenokContainer = Color(hex: 0xE1F5FE)

    static let light = MeshPalette()
}

struct MeshDarkPalette {
    let primary = Color(hex: 0xD0BCFF)
    let onPrimary = Color(hex: 0x381E72)
    let primaryContainer = Color(hex: 0x4F378B)
    let onPrimaryContainer = Color(hex: 0xEADDFF)

    let secondary = Color(hex: 0xCCC2DC)
    let onSecondary = Color(hex: 0x332D41)
    let secondaryContainer = Color(hex: 0x4A4458)
    let onSecondaryContainer = Color(hex: 0xE8DEF8)

    let tertiary = Color(hex: 0xEFB8C8)
    let onTertiary = Color(hex: 0x492532)
    let tertiaryContainer = Color(hex: 0x633B48)
    let onTertiaryContainer = Color(hex: 0xFFD8E4)

    let surface = Color(hex: 0x141218)
    let onSurface = Color(hex: 0xE6E0E9)
    let surfaceVariant = Color(hex: 0x49454F)
    let onSurfaceVariant = Color(hex: 0xCAC4D0)

    let surfaceContainerLowest = Color(hex: 0x0F0D13)
    let surfaceContainerLow = Color(hex: 0x1D1B20)
    let surfaceContainer = Color(hex: 0x211F26)
    let surfaceContainerHigh = Color(hex: 0x2B2930)
    let surfaceContainerHighest = Color(hex: 0x36343B)

    let outline = Color(hex: 0x938F99)
    let outlineVariant = Color(hex: 0x49454F)

    let error = Color(hex: 0xF2B8B5)
    let onError = Color(hex: 0x601410)
    let errorContainer = Color(hex: 0x8C1D18)
    let onErrorContainer = Color(hex: 0xF9DEDC)

    let success = Color(hex: 0x81C784)
    let successContainer = Color(hex: 0x1B3B1D)
    let warning = Color(hex: 0xFFB74D)
    let warningContainer = Color(hex: 0x422812)
    let info = Color(hex: 0x64B5F6)
    let infoContainer = Color(hex: 0x132F52)
    let gold = Color(hex: 0xFFD54F)
    let goldContainer = Color(hex: 0x3E3100)
    let moskvenok = Color(hex: 0x4FC3F7)
    let moskvenokContainer = Color(hex: 0x0B3345)

    static let dark = MeshDarkPalette()
}

/// Глобальная палитра приложения. Значения одинаковы по смыслу для светлой и тёмной темы.
final class AppTheme: ObservableObject {
    static let shared = AppTheme()

    @Published var isDark: Bool = false {
        didSet { UserDefaults.standard.set(isDark, forKey: "mesh.theme.dark") }
    }

    private init() {
        isDark = UserDefaults.standard.bool(forKey: "mesh.theme.dark")
    }

    private var l: MeshPalette { MeshPalette.light }
    private var d: MeshDarkPalette { MeshDarkPalette.dark }

    var primary: Color { isDark ? d.primary : l.primary }
    var onPrimary: Color { isDark ? d.onPrimary : l.onPrimary }
    var primaryContainer: Color { isDark ? d.primaryContainer : l.primaryContainer }
    var onPrimaryContainer: Color { isDark ? d.onPrimaryContainer : l.onPrimaryContainer }

    var secondary: Color { isDark ? d.secondary : l.secondary }
    var onSecondary: Color { isDark ? d.onSecondary : l.onSecondary }
    var secondaryContainer: Color { isDark ? d.secondaryContainer : l.secondaryContainer }
    var onSecondaryContainer: Color { isDark ? d.onSecondaryContainer : l.onSecondaryContainer }

    var tertiary: Color { isDark ? d.tertiary : l.tertiary }
    var onTertiary: Color { isDark ? d.onTertiary : l.onTertiary }
    var tertiaryContainer: Color { isDark ? d.tertiaryContainer : l.tertiaryContainer }
    var onTertiaryContainer: Color { isDark ? d.onTertiaryContainer : l.onTertiaryContainer }

    var surface: Color { isDark ? d.surface : l.surface }
    var onSurface: Color { isDark ? d.onSurface : l.onSurface }
    var surfaceVariant: Color { isDark ? d.surfaceVariant : l.surfaceVariant }
    var onSurfaceVariant: Color { isDark ? d.onSurfaceVariant : l.onSurfaceVariant }

    var surfaceContainerLowest: Color { isDark ? d.surfaceContainerLowest : l.surfaceContainerLowest }
    var surfaceContainerLow: Color { isDark ? d.surfaceContainerLow : l.surfaceContainerLow }
    var surfaceContainer: Color { isDark ? d.surfaceContainer : l.surfaceContainer }
    var surfaceContainerHigh: Color { isDark ? d.surfaceContainerHigh : l.surfaceContainerHigh }
    var surfaceContainerHighest: Color { isDark ? d.surfaceContainerHighest : l.surfaceContainerHighest }

    var outline: Color { isDark ? d.outline : l.outline }
    var outlineVariant: Color { isDark ? d.outlineVariant : l.outlineVariant }

    var error: Color { isDark ? d.error : l.error }
    var onError: Color { isDark ? d.onError : l.onError }
    var errorContainer: Color { isDark ? d.errorContainer : l.errorContainer }
    var onErrorContainer: Color { isDark ? d.onErrorContainer : l.onErrorContainer }

    var success: Color { isDark ? d.success : l.success }
    var successContainer: Color { isDark ? d.successContainer : l.successContainer }
    var warning: Color { isDark ? d.warning : l.warning }
    var warningContainer: Color { isDark ? d.warningContainer : l.warningContainer }
    var info: Color { isDark ? d.info : l.info }
    var infoContainer: Color { isDark ? d.infoContainer : l.infoContainer }
    var gold: Color { isDark ? d.gold : l.gold }
    var goldContainer: Color { isDark ? d.goldContainer : l.goldContainer }
    var moskvenok: Color { isDark ? d.moskvenok : l.moskvenok }
    var moskvenokContainer: Color { isDark ? d.moskvenokContainer : l.moskvenokContainer }

    var accent: Color { primary }

    /// Цвет оценки по значению (как в Android ScoreGreen/Blue/Orange/Red).
    func scoreColor(_ value: Int) -> Color {
        switch value {
        case 5: return success
        case 4: return info
        case 3: return warning
        default: return error
        }
    }

    func scoreContainer(_ value: Int) -> Color {
        switch value {
        case 5: return successContainer
        case 4: return infoContainer
        case 3: return warningContainer
        default: return errorContainer
        }
    }

    /// Акцентный градиент шапок.
    var headerGradient: LinearGradient {
        LinearGradient(
            colors: [primary, primary.opacity(0.78), secondary.opacity(0.85)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    func applyAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(surface)
        appearance.titleTextAttributes = [.foregroundColor: UIColor(onSurface)]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor(onSurface)]

        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance

        let tab = UITabBarAppearance()
        tab.configureWithOpaqueBackground()
        tab.backgroundColor = UIColor(surfaceContainer)
        UITabBar.appearance().standardAppearance = tab
        if #available(iOS 15.0, *) {
            UITabBar.appearance().scrollEdgeAppearance = tab
        }
    }
}

// MARK: - Типографика

extension Font {
    static func mesh(_ size: CGFloat, _ weight: Font.Weight = .regular, rounded: Bool = false) -> Font {
        .system(size: size, weight: weight, design: rounded ? .rounded : .default)
    }
}
