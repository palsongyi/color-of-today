import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            TodayView()
                .tabItem { Label("Today", systemImage: "sun.max") }

            WeekendView()
                .tabItem { Label("Weekend", systemImage: "calendar") }

            MyPageView()
                .tabItem { Label("MyPage", systemImage: "person") }
        }
    }
}

#Preview {
    TodayView()
}
