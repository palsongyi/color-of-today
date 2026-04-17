import SwiftUI

struct RootView: View {
    @ObservedObject var session = SessionService.shared

    var body: some View {
        if session.isLoggedIn {
            MainTabView()
        } else {
            LoginView()
        }
    }
}
