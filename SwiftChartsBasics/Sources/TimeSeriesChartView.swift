import SwiftUI
import Charts

struct TimeSeriesChartView: View {
    let data: [DailyMetric]

    init() {
        let calendar = Calendar.current
        let today = Date()
        data = (0..<14).map { dayOffset in
            let date = calendar.date(byAdding: .day, value: -dayOffset, to: today)!
            let value = Double.random(in: 100...500)
            return DailyMetric(date: date, value: value)
        }.reversed()
    }

    var body: some View {
        Chart(data) { item in
            LineMark(
                x: .value("Date", item.date, unit: .day),
                y: .value("Value", item.value)
            )
            .interpolationMethod(.catmullRom)

            AreaMark(
                x: .value("Date", item.date, unit: .day),
                y: .value("Value", item.value)
            )
            .foregroundStyle(.blue.opacity(0.1))
            .interpolationMethod(.catmullRom)
        }
        .chartXAxis {
            AxisMarks(values: .stride(by: .day, count: 3)) { _ in
                AxisGridLine()
                AxisValueLabel(format: .dateTime.month().day())
            }
        }
        .frame(height: 300)
        .padding()
    }
}

#Preview {
    TimeSeriesChartView()
}