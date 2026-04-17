import Foundation
import Combine

class TodayViewModel: ObservableObject {
    @Published var selectedDate = Date()
    @Published var selectedColor: MoodColor?
    @Published var memo: String = ""

    @Published var entries: [Date: DailyEntry] = [:]

    func save() {
        guard selectedDate <= Date() else { return }

        let trimmedMemo = String(memo.prefix(7))

        let entry = DailyEntry(
            date: selectedDate,
            color: selectedColor ?? .mint,
            memo: trimmedMemo
        )

        entries[Calendar.current.startOfDay(for: selectedDate)] = entry
    }
}
