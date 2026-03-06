import SwiftUI
import Charts

struct ChartWithReferenceLineView: View {
    let data: [MonthlySales] = [
        MonthlySales(month: "Jan", revenue: 5000),
        MonthlySales(month: "Feb", revenue: 8000),
        MonthlySales(month: "Mar", revenue: 7500),
        MonthlySales(month: "Apr", revenue: 12000),
        MonthlySales(month: "May", revenue: 9500),
        MonthlySales(month: "Jun", revenue: 11000)
    ]

    var average: Double {
        data.map(\.revenue).reduce(0, +) / Double(data.count)
    }

    var body: some View {
        Chart {
            ForEach(data) { item in
                BarMark(
                    x: .value("Month", item.month),
                    y: .value("Revenue", item.revenue)
                )
                .foregroundStyle(.blue)
            }

            RuleMark(y: .value("Average", average))
                .foregroundStyle(.orange)
                .lineStyle(StrokeStyle(lineWidth: 2, dash: [5, 5]))
                .annotation(position: .top, alignment: .leading) {
                    Text("Avg: $\(Int(average))")
                        .font(.caption)
                        .foregroundStyle(.orange)
                }
        }
        .frame(height: 300)
        .padding()
    }
}

#Preview {
    ChartWithReferenceLineView()
}