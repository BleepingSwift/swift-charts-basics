import Foundation

struct MonthlySales: Identifiable {
    let id = UUID()
    let month: String
    let revenue: Double
}

struct SalesByCategory: Identifiable {
    let id = UUID()
    let month: String
    let category: String
    let revenue: Double
}

struct DailyMetric: Identifiable {
    let id = UUID()
    let date: Date
    let value: Double
}