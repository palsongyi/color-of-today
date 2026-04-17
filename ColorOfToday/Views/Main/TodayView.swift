import SwiftUI

struct TodayView: View {
    @StateObject var vm = TodayViewModel()

    var body: some View {
        VStack {
            DatePicker("Date", selection: $vm.selectedDate, displayedComponents: .date)

            HStack {
                ForEach(MoodColor.allCases) { color in
                    Circle()
                        .fill(color.color)
                        .frame(width: 30, height: 30)
                        .onTapGesture {
                            vm.selectedColor = color
                        }
                }
            }

            TextField("메모 (7자)", text: $vm.memo)

            Button("Save") {
                vm.save()
            }
            .disabled(vm.selectedDate > Date())
        }
        .padding()
    }
}

#Preview {
    TodayView()
}
