//
//  AppShapes.swift
//  MeshExpressive
//

import SwiftUI

struct ExclusiveCardShape: Shape {
    func path(in rect: CGRect) -> Path {
        RoundedRectangle(cornerRadius: 28, style: .continuous).path(in: rect)
    }
}

struct ExpressiveCardShape: Shape {
    func path(in rect: CGRect) -> Path {
        RoundedRectangle(cornerRadius: 20, style: .continuous).path(in: rect)
    }
}

struct PillShape: Shape {
    func path(in rect: CGRect) -> Path {
        Capsule().path(in: rect)
    }
}

struct SmallPillShape: Shape {
    func path(in rect: CGRect) -> Path {
        RoundedRectangle(cornerRadius: 8, style: .continuous).path(in: rect)
    }
}

extension View {
    func cardStyle() -> some View {
        self
            .background(Color("MeshSurfaceContainer"))
            .clipShape(ExpressiveCardShape())
    }

    func pillStyle(fill: Color) -> some View {
        self
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(fill)
            .clipShape(PillShape())
    }
}