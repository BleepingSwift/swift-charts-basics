import SwiftUI
import Charts

struct SalesChartView: View {
    let data: [MonthlySales] = [
        MonthlySales(month: "Jan", revenue: 5000),
        MonthlySales(month: "Feb", revenue: 8000),
        MonthlySales(month: "Mar", revenue: 7500),
        MonthlySales(month: "Apr", revenue: 12000),
        MonthlySales(month: "May", revenue: 9500),
        MonthlySales(month: "Jun", revenue: 11000)
    ]

    var body: some View {
        Chart(data) { item in
            BarMark(
                x: .value("Month", item.month),
                y: .value("Revenue", item.revenue)
            )
        }
        .frame(height: 300)
        .padding()
    }
}

#Preview {
    SalesChartView()
}