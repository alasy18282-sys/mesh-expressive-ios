//
//  AppTheme.swift
//  MeshExpressive
//
//  Дизайн-система: Material Design 3, перенесена с Android mesh_expressive.
//  Цвета, типографика, формы — в точности как в исходнике.
//

import SwiftUI

class AppTheme: ObservableObject {
    static let shared = AppTheme()

    @Published var colorScheme: ColorScheme = .light

    var primary: Color { Color("MeshPrimary") }
    var onPrimary: Color { Color("MeshOnPrimary") }
    var primaryContainer: Color { Color("MeshPrimaryContainer") }
    var onPrimaryContainer: Color { Color("MeshOnPrimaryContainer") }

    var secondary: Color { Color("MeshSecondary") }
    var onSecondary: Color { Color("MeshOnSecondary") }
    var secondaryContainer: Color { Color("MeshSecondaryContainer") }
    var onSecondaryContainer: Color { Color("MeshOnSecondaryContainer") }

    var tertiary: Color { Color("MeshTertiary") }
    var onTertiary: Color { Color("MeshOnTertiary") }
    var tertiaryContainer: Color { Color("MeshTertiaryContainer") }
    var onTertiaryContainer: Color { Color("MeshOnTertiaryContainer") }

    var surface: Color { Color("MeshSurface") }
    var onSurface: Color { Color("MeshOnSurface") }
    var surfaceContainer: Color { Color("MeshSurfaceContainer") }
    var surfaceContainerLow: Color { Color("MeshSurfaceContainerLow") }
    var surfaceContainerHigh: Color { Color("MeshSurfaceContainerHigh") }

    var onSurfaceVariant: Color { Color("MeshOnSurfaceVariant") }
    var outline: Color { Color("MeshOutline") }

    var error: Color { Color("MeshError") }
    var onError: Color { Color("MeshOnError") }
    var errorContainer: Color { Color("MeshErrorContainer") }

    var accentColor: Color { primary }

    var gradientStart: Color { primary }
    var gradientEnd: Color { secondary }

    func applyAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(surface)
        appearance.titleTextAttributes = [.foregroundColor: UIColor(onSurface)]
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }

    private init() {}
}