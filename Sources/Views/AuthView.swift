import SwiftUI

struct AuthView: View {
    @EnvironmentObject private var vk: VKService
    @State private var token: String = ""
    @State private var showTokenInfo = false

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Вход VK")) {
                    SecureField("Токен доступа VK", text: $token)
                        .textContentType(.password)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)

                    Button("Войти") {
                        vk.signIn(token: token)
                    }
                    .disabled(token.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }

                Section(header: Text("Как это работает")) {
                    Text("Это шаблон приложения-плеера. Официальный API VK для музыки ограничен. Вставьте свой токен (или подключите свой backend) в VKService для реальной загрузки аудио.")
                        .font(.footnote)
                        .foregroundColor(.secondary)

                    Button(showTokenInfo ? "Скрыть подсказку" : "Показать подсказку") {
                        showTokenInfo.toggle()
                    }
                    if showTokenInfo {
                        Text("Для личного теста можно войти с любым непустым токеном — приложение загрузит демо-треки, чтобы проверить плеер.")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                    }
                }

                if let error = vk.errorMessage {
                    Section {
                        Text(error)
                            .foregroundColor(.red)
                            .font(.footnote)
                    }
                }
            }
            .navigationTitle("VK Music")
        }
    }
}
