import SwiftUI

struct MyPageView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("user@email.com")

            Button("Logout") {
                SessionService.shared.logout()
            }

            Button("탈퇴") {
                // 나중 구현
            }
            .font(.caption)
        }
    }
}

#Preview {
    TodayView()
}
