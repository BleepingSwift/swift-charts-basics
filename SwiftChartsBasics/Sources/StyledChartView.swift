import SwiftUI
import Charts

struct StyledChartView: View {
    let data: [MonthlySales] = [
        MonthlySales(month: "Jan", revenue: 5000),
        MonthlySales(month: "Feb", revenue: 8000),
        MonthlySales(month: "Mar", revenue: 7500),
        MonthlySales(month: "Apr", revenue: 12000)
    ]

    var body: some View {
        Chart(data) { item in
            BarMark(
                x: .value("Month", item.month),
                y: .value("Revenue", item.revenue)
            )
            .foregroundStyle(
                .linearGradient(
                    colors: [.blue, .purple],
                    startPoint: .bottom,
                    endPoint: .top
                )
            )
            .cornerRadius(8)
        }
        .chartYAxis {
            AxisMarks(position: .leading)
        }
        .chartXAxis {
            AxisMarks { _ in
                AxisValueLabel()
                    .font(.caption)
            }
        }
        .frame(height: 300)
        .padding()
    }
}

#Preview {
    StyledChartView()
}