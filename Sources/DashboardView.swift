import SwiftUI

struct DashboardView: View {
    @State private var selected = 0

    private let pages = [
        ("HAIDER", "WATCH ULTIMATE", "sparkles"),
        ("Quick Tools", "Your watch companion", "bolt.fill"),
        ("About", "Built for Apple Watch", "info.circle")
    ]

    var body: some View {
        TabView(selection: $selected) {
            ForEach(Array(pages.enumerated()), id: \.offset) { index, page in
                VStack(spacing: 10) {
                    Image(systemName: page.2)
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundStyle(.cyan)
                    Text(page.0)
                        .font(.headline)
                        .foregroundStyle(.white)
                    Text(page.1)
                        .font(.caption2)
                        .foregroundStyle(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .containerBackground(.black.gradient, for: .tabView)
                .tag(index)
            }
        }
        .tabViewStyle(.verticalPage)
    }
}
