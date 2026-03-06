import SwiftUI
import Charts

struct InteractiveChartView: View {
    let data: [MonthlySales] = [
        MonthlySales(month: "Jan", revenue: 5000),
        MonthlySales(month: "Feb", revenue: 8000),
        MonthlySales(month: "Mar", revenue: 7500),
        MonthlySales(month: "Apr", revenue: 12000),
        MonthlySales(month: "May", revenue: 9500),
        MonthlySales(month: "Jun", revenue: 11000)
    ]

    @State private var selectedMonth: String?

    var body: some View {
        VStack {
            Chart(data) { item in
                BarMark(
                    x: .value("Month", item.month),
                    y: .value("Revenue", item.revenue)
                )
                .foregroundStyle(selectedMonth == item.month ? .blue : .gray)
            }
            .chartXSelection(value: $selectedMonth)
            .frame(height: 300)

            if let month = selectedMonth,
               let item = data.first(where: { $0.month == month }) {
                Text("\(month): $\(Int(item.revenue))")
                    .font(.headline)
                    .padding()
            }
        }
        .padding()
    }
}

#Preview {
    InteractiveChartView()
}