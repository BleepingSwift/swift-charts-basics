import SwiftUI
import Charts

struct AccessibleChartView: View {
    let data: [MonthlySales] = [
        MonthlySales(month: "January", revenue: 5000),
        MonthlySales(month: "February", revenue: 8000),
        MonthlySales(month: "March", revenue: 7500)
    ]

    var body: some View {
        Chart(data) { item in
            BarMark(
                x: .value("Month", item.month),
                y: .value("Revenue", item.revenue)
            )
            .accessibilityLabel("\(item.month)")
            .accessibilityValue("$\(Int(item.revenue)) in revenue")
        }
        .frame(height: 300)
        .padding()
    }
}

#Preview {
    AccessibleChartView()
}