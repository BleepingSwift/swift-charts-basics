import SwiftUI
import Charts

struct MultipleMarksView: View {
    let data: [MonthlySales] = [
        MonthlySales(month: "Jan", revenue: 5000),
        MonthlySales(month: "Feb", revenue: 8000),
        MonthlySales(month: "Mar", revenue: 7500),
        MonthlySales(month: "Apr", revenue: 12000)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 40) {
                Chart(data) { item in
                    LineMark(
                        x: .value("Month", item.month),
                        y: .value("Revenue", item.revenue)
                    )
                }
                .frame(height: 150)

                Chart(data) { item in
                    PointMark(
                        x: .value("Month", item.month),
                        y: .value("Revenue", item.revenue)
                    )
                }
                .frame(height: 150)

                Chart(data) { item in
                    AreaMark(
                        x: .value("Month", item.month),
                        y: .value("Revenue", item.revenue)
                    )
                }
                .frame(height: 150)
            }
            .padding()
        }
    }
}

#Preview {
    MultipleMarksView()
}