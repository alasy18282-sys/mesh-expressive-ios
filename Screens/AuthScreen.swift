//
//  AuthScreen.swift
//  MeshExpressive
//
//  Экран входа. Дизайн M3: градиентная шапка, карточка полей, крупная кнопка.
//

import SwiftUI

struct AuthScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    @State private var login = ""
    @State private var password = ""
    @State private var region = "Москва"
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var showPassword = false

    private let regions = ["Москва", "Московская область", "Санкт-Петербург", "Республика Татарстан", "Другой регион"]

    private var canSubmit: Bool {
        !login.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !password.isEmpty
    }

    var body: some View {
        ZStack(alignment: .top) {
            theme.surface.ignoresSafeArea()

            // Градиентная шапка
            LinearGradient(
                colors: [theme.primary, theme.secondary.opacity(0.92)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 320)
            .clipShape(RoundedRectangle(cornerRadius: 36, style: .continuous))
            .ignoresSafeArea(edges: .top)
            .overlay(
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 240, height: 240)
                    .offset(x: 130, y: -60),
                alignment: .topTrailing
            )

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    header
                        .padding(.top, 40)

                    formCard
                        .padding(.horizontal, 20)

                    VStack(spacing: 12) {
                        FilledButton(
                            title: "Войти",
                            icon: "arrow.right.circle.fill",
                            isLoading: isLoading,
                            enabled: canSubmit,
                            action: attemptLogin
                        )

                        OutlinedButton(title: "Войти через Госуслуги", icon: "person.badge.shield.checkmark") {
                            entryDemo(note: "Вход через ЕСИА появится в следующем обновлении. Открыт демо-режим.")
                        }

                        Button(action: { entryDemo(note: nil) }) {
                            Text("Продолжить в демо-режиме")
                                .font(.mesh(14, .semibold))
                                .foregroundColor(theme.primary)
                                .padding(.vertical, 6)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 20)

                    if let error = errorMessage {
                        HStack(spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                            Text(error)
                                .font(.mesh(13, .medium))
                        }
                        .foregroundColor(theme.error)
                        .padding(.horizontal, 20)
                        .multilineTextAlignment(.center)
                    }

                    VStack(spacing: 6) {
                        Text("При первом входе используйте учётную запись ЕСИА или МЭШ")
                            .font(.mesh(12))
                            .foregroundColor(theme.onSurfaceVariant)
                            .multilineTextAlignment(.center)
                        Text("Версия 2.9.7 · сборка iOS")
                            .font(.mesh(11))
                            .foregroundColor(theme.outline)
                    }
                    .padding(.horizontal, 32)
                    .padding(.bottom, 30)
                }
            }
        }
    }

    // MARK: - Шапка

    private var header: some View {
        VStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.18))
                    .frame(width: 96, height: 96)
                Image(systemName: "book.closed.fill")
                    .font(.mesh(42, .semibold))
                    .foregroundColor(.white)
            }

            VStack(spacing: 4) {
                Text("Дневник МЭШ")
                    .font(.mesh(30, .bold, rounded: true))
                    .foregroundColor(.white)
                Text("Московская электронная школа")
                    .font(.mesh(14, .medium))
                    .foregroundColor(.white.opacity(0.85))
            }
        }
    }

    // MARK: - Карточка формы

    private var formCard: some View {
        VStack(spacing: 16) {
            Text("Вход в личный кабинет")
                .font(.mesh(19, .bold, rounded: true))
                .foregroundColor(theme.onSurface)
                .frame(maxWidth: .infinity, alignment: .leading)

            inputField(
                icon: "person.fill",
                placeholder: "Логин или СНИЛС",
                text: $login,
                isSecure: false
            )

            HStack(spacing: 8) {
                HStack(spacing: 10) {
                    Image(systemName: "lock.fill")
                        .font(.mesh(15))
                        .foregroundColor(theme.onSurfaceVariant)
                    Group {
                        if showPassword {
                            TextField("Пароль", text: $password)
                        } else {
                            SecureField("Пароль", text: $password)
                        }
                    }
                    .font(.mesh(16))
                    .foregroundColor(theme.onSurface)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)

                    Button(action: { showPassword.toggle() }) {
                        Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                            .font(.mesh(15))
                            .foregroundColor(theme.onSurfaceVariant)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(theme.surfaceContainerLow)
                .clipShape(SmallPillShape())
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(theme.outlineVariant, lineWidth: 1)
                )
            }

            Menu {
                ForEach(regions, id: \.self) { item in
                    Button(action: { region = item }) {
                        if item == region {
                            Label(item, systemImage: "checkmark")
                        } else {
                            Text(item)
                        }
                    }
                }
            } label: {
                HStack(spacing: 10) {
                    Image(systemName: "mappin.and.ellipse")
                        .font(.mesh(15))
                        .foregroundColor(theme.onSurfaceVariant)
                    Text(region)
                        .font(.mesh(16))
                        .foregroundColor(theme.onSurface)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.mesh(12, .semibold))
                        .foregroundColor(theme.onSurfaceVariant)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(theme.surfaceContainerLow)
                .clipShape(SmallPillShape())
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(theme.outlineVariant, lineWidth: 1)
                )
            }

            HStack(spacing: 6) {
                Image(systemName: "info.circle")
                    .font(.mesh(12))
                Text("Данные защищены и передаются только в МЭШ")
                    .font(.mesh(12))
            }
            .foregroundColor(theme.onSurfaceVariant)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(20)
        .background(theme.surfaceContainerLowest)
        .clipShape(ExpressiveCardShape(radius: 28))
        .shadow(color: Color.black.opacity(theme.isDark ? 0.35 : 0.10), radius: 18, x: 0, y: 8)
    }

    private func inputField(icon: String, placeholder: String, text: Binding<String>, isSecure: Bool) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.mesh(15))
                .foregroundColor(theme.onSurfaceVariant)
            TextField(placeholder, text: text)
                .font(.mesh(16))
                .foregroundColor(theme.onSurface)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .keyboardType(.emailAddress)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(theme.surfaceContainerLow)
        .clipShape(SmallPillShape())
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(theme.outlineVariant, lineWidth: 1)
        )
    }

    // MARK: - Действия

    private func attemptLogin() {
        errorMessage = nil
        isLoading = true

        Task {
            do {
                let profile = try await MeshService.shared.login(
                    login: login,
                    password: password,
                    region: region
                )
                await MainActor.run {
                    isLoading = false
                    session.signIn(profile: profile, demo: false)
                }
            } catch {
                await MainActor.run {
                    isLoading = false
                    errorMessage = error.localizedDescription
                }
            }
        }
    }

    private func entryDemo(note: String?) {
        errorMessage = note
        session.signIn(profile: DemoData.profile, demo: true)
    }
}
