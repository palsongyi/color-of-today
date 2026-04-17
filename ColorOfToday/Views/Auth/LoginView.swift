import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Color of Today")
                .font(.largeTitle)

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            Button("Login") {
                SessionService.shared.login()
            }

            Button("Sign Up") {
                SessionService.shared.login()
            }
        }
        .padding()
    }
}

#Preview {
    TodayView()
}
