//
//  AuthScreen.swift
//  MeshExpressive
//
//  Экран входа — минималистичный, только вход через school.mos.ru.
//

import SwiftUI

struct AuthScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    var body: some View {
        ZStack {
            theme.background.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // Логотип
                Image(systemName: "book.closed.fill")
                    .font(.pixel(64, .bold))
                    .foregroundColor(theme.primary)
                    .padding(.bottom, 24)

                Text("Дневник МЭШ")
                    .font(.pixel(34, .bold))
                    .foregroundColor(.white)
                    .padding(.bottom, 8)

                Text("Вход в личный кабинет через школьный портал МЭШ")
                    .font(.pixel(15))
                    .foregroundColor(theme.onSurfaceVariant)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 56)
                    .padding(.bottom, 60)

                // Главная кнопка — вход через school.mos.ru
                Button(action: openSchoolMosRu) {
                    Text("Войти через school.mos.ru")
                        .font(.pixel(16, .semibold))
                        .foregroundColor(Color(hex: 0x2A241E))
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(theme.primary)
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 32)

                Button(action: { session.signIn(profile: DemoData.profile, demo: true) }) {
                    Text("Продолжить без входа (демо)")
                        .font(.pixel(14, .medium))
                        .foregroundColor(theme.onSurfaceVariant)
                        .padding(.vertical, 10)
                }
                .buttonStyle(.plain)

                Spacer().frame(height: 40)

                Text("Версия 2.9.7 · сборка iOS")
                    .font(.pixel(12))
                    .foregroundColor(theme.onSurfaceMuted)

                Spacer().frame(height: 24)
            }
        }
    }

    private func openSchoolMosRu() {
        guard let url = URL(string: "https://school.mos.ru") else { return }
        UIApplication.shared.open(url)
        session.signIn(profile: DemoData.profile, demo: true)
    }
}
