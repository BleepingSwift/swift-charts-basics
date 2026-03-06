import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Bar Chart") {
                    SalesChartView()
                        .navigationTitle("Bar Chart")
                }

                NavigationLink("Line, Point & Area") {
                    MultipleMarksView()
                        .navigationTitle("Mark Types")
                }

                NavigationLink("Combined Marks") {
                    CombinedMarksView()
                        .navigationTitle("Combined Marks")
                }

                NavigationLink("Multi-Series") {
                    MultiSeriesChartView()
                        .navigationTitle("Multi-Series")
                }

                NavigationLink("Styled Chart") {
                    StyledChartView()
                        .navigationTitle("Styled Chart")
                }

                NavigationLink("Time Series") {
                    TimeSeriesChartView()
                        .navigationTitle("Time Series")
                }

                NavigationLink("Interactive Selection") {
                    InteractiveChartView()
                        .navigationTitle("Interactive")
                }

                NavigationLink("Reference Line") {
                    ChartWithReferenceLineView()
                        .navigationTitle("Reference Line")
                }

                NavigationLink("Accessible Chart") {
                    AccessibleChartView()
                        .navigationTitle("Accessibility")
                }
            }
            .navigationTitle("Swift Charts")
        }
    }
}

#Preview {
    ContentView()
}