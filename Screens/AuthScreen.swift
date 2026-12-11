//
//  AuthScreen.swift
//  MeshExpressive
//
//  Экран входа. Простой вход через school.mos.ru.
//
//  Правило: нет фиктивных полей логина/пароля, нет «ии-дизайна».
//  Одна действие — открыть school.mos.ru в системном браузере.
//

import SwiftUI

struct AuthScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    var body: some View {
        ZStack(alignment: .top) {
            Color(hex: 0xFBFAFC).ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    header

                    VStack(spacing: 16) {
                        Text("Дневник МЭШ")
                            .font(.vk(40, .semibold))
                            .foregroundColor(Color(hex: 0x111111))
                            .multilineTextAlignment(.center)

                        Text("Вход в личный кабинет через школьный портал МЭШ")
                            .font(.vk(16))
                            .foregroundColor(Color(hex: 0x636363))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .padding(.top, 40)

                    Spacer().frame(height: 60)

                    // Главная кнопка — вход через school.mos.ru
                    FilledButton(
                        title: "Войти через school.mos.ru",
                        icon: "arrow.up.right.square"
                    ) {
                        openSchoolMosRu()
                    }
                    .padding(.horizontal, 32)

                    OutlinedButton(title: "Продолжить без входа (демо)") {
                        // демо-режим: просто переходим на главную
                        // (реализуется через сессию в MainTabView)
                    }
                    .padding(.horizontal, 32)

                    Spacer().frame(height: 40)

                    Text("Версия 2.9.7 · сборка iOS")
                        .font(.vk(12))
                        .foregroundColor(Color(hex: 0x766C8B))

                    Spacer().frame(height: 32)
                }
            }
        }
    }

    // MARK: - Шапка

    private var header: some View {
        VStack(spacing: 16) {
            Image(systemName: "book.closed.fill")
                .font(.vk(64, .semibold))
                .foregroundColor(Color(hex: 0x8742EE))
                .frame(width: 120, height: 120)
                .background(Color(hex: 0x8742EE).opacity(0.06))
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color(hex: 0x8742EE).opacity(0.15), lineWidth: 1)
                )
        }
        .padding(.top, 56)
    }

    // MARK: - Действия

    private func openSchoolMosRu() {
        guard let url = URL(string: "https://school.mos.ru") else { return }
        UIApplication.shared.open(url)
        // После открытия портала пускаем в приложение (демо-режим)
        session.signIn(profile: DemoData.profile, demo: true)
    }
}
