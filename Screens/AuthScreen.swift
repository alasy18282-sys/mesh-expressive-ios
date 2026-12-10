//
//  AuthScreen.swift
//  MeshExpressive
//

import SwiftUI

struct AuthScreen: View {
    @EnvironmentObject var session: SessionManager
    @EnvironmentObject var theme: AppTheme

    @State private var login = ""
    @State private var password = ""
    @State private var region = ""
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var showRegionField = false

    var body: some View {
        NavigationView {
            ZStack {
                theme.surface.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 24) {
                        VStack(spacing: 12) {
                            Image(systemName: "book.fill")
                                .font(.system(size: 60))
                                .foregroundColor(theme.primary)
                            Text("Дневник МЭШ")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(theme.onSurface)
                            Text("Вход в личный кабинет")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(theme.onSurfaceVariant)
                        }
                        .padding(.top, 60)
                        VStack(spacing: 16) {
                            TextField("Логин / ЕСИА", text: $login)
                                .textInputAutocapitalization(.never)
                                .disableAutocorrection(true)
                                .padding()
                                .background(theme.surfaceContainerLow)
                                .clipShape(SmallPillShape())
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(theme.outline, lineWidth: 1)
                                )
                            SecureField("Пароль", text: $password)
                                .padding()
                                .background(theme.surfaceContainerLow)
                                .clipShape(SmallPillShape())
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(theme.outline, lineWidth: 1)
                                )
                            if showRegionField {
                                TextField("Регион (опционально)", text: $region)
                                    .textInputAutocapitalization(.never)
                                    .disableAutocorrection(true)
                                    .padding()
                                    .background(theme.surfaceContainerLow)
                                    .clipShape(SmallPillShape())
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(theme.outline, lineWidth: 1)
                                    )
                            }
                            Button("Регион") {
                                showRegionField.toggle()
                            }
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(theme.primary)
                        }
                        .padding(.horizontal, 24)
                        Button(action: attemptLogin) {
                            HStack {
                                if isLoading {
                                    ProgressView()
                                        .scaleEffect(0.8)
                                        .progressViewStyle(CircularProgressViewStyle())
                                }
                                Text(isLoading ? "Вход..." : "Войти")
                                    .font(.system(size: 18, weight: .semibold))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(login.isEmpty || password.isEmpty ? theme.onSurfaceVariant.opacity(0.3) : theme.primary)
                            .foregroundColor(.white)
                            .clipShape(PillShape())
                            .disabled(login.isEmpty || password.isEmpty || isLoading)
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 8)
                        if let error = errorMessage {
                            Text(error)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(theme.error)
                                .padding(.horizontal, 24)
                        }
                        VStack(spacing: 8) {
                            Button("Войти через Госуслуги") {
                            }
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(theme.primary)
                            Text("При первом входе используйте учётную запись ЕСИА или МЭШ")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(theme.onSurfaceVariant)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.top, 20)
                        .padding(.horizontal, 24)
                        Spacer(minLength: 40)
                    }
                }
            }
            .navigationTitle("")
            .navigationBarHidden(true)
        }
    }

    private func attemptLogin() {
        isLoading = true
        errorMessage = nil
        Task {
            do {
                let response = try await MeshApiService.shared.login(
                    login: login,
                    password: password,
                    region: region.isEmpty ? nil : region
                )
                await MainActor.run {
                    session.saveAuth(token: response.token, user: response.user)
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    errorMessage = error.localizedDescription
                    isLoading = false
                }
            }
        }
    }
}