import SwiftUI
import Charts

struct MultiSeriesChartView: View {
    let data: [SalesByCategory] = [
        SalesByCategory(month: "Jan", category: "Electronics", revenue: 5000),
        SalesByCategory(month: "Jan", category: "Clothing", revenue: 3000),
        SalesByCategory(month: "Feb", category: "Electronics", revenue: 8000),
        SalesByCategory(month: "Feb", category: "Clothing", revenue: 4500),
        SalesByCategory(month: "Mar", category: "Electronics", revenue: 7500),
        SalesByCategory(month: "Mar", category: "Clothing", revenue: 5200),
        SalesByCategory(month: "Apr", category: "Electronics", revenue: 12000),
        SalesByCategory(month: "Apr", category: "Clothing", revenue: 6800)
    ]

    var body: some View {
        Chart(data) { item in
            LineMark(
                x: .value("Month", item.month),
                y: .value("Revenue", item.revenue)
            )
            .foregroundStyle(by: .value("Category", item.category))
            .symbol(by: .value("Category", item.category))
        }
        .frame(height: 300)
        .padding()
    }
}

#Preview {
    MultiSeriesChartView()
}