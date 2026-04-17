import SwiftUI

@main
struct ColorOfTodayApp: App {
    @StateObject var session = SessionService.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .onAppear {
                    session.checkSession()
                }
        }
    }
}
