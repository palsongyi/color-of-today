import SwiftUI

struct WeekendView: View {
    @StateObject var vm = TodayViewModel()

    var last7Days: [Date] {
        (0..<7).map {
            Calendar.current.date(byAdding: .day, value: -$0, to: Date())!
        }
    }

    var body: some View {
        VStack {
            Text("최근 7일")

            HStack {
                ForEach(last7Days, id: \.self) { date in
                    let entry = vm.entries[Calendar.current.startOfDay(for: date)]

                    VStack {
                        Text("\(Calendar.current.component(.day, from: date))")

                        Circle()
                            .fill(entry?.color.color ?? Color.gray.opacity(0.2))
                            .frame(width: 20, height: 20)

                        Text(entry?.memo ?? "")
                            .font(.caption)
                    }
                }
            }

            // 하단 요약 색
            HStack {
                ForEach(MoodColor.allCases) { color in
                    Rectangle()
                        .fill(color.color)
                        .frame(height: 10)
                }
            }
        }
        .padding()
    }
}

#Preview {
    TodayView()
}
