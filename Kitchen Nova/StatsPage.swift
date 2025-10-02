import SwiftUI

struct StatsPage: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("📊 Your Kitchen Stats")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.top)

                // Stats cards
                VStack(spacing: 16) {
                    StatsCard(
                        icon: "📦",
                        title: "Total Items",
                        value: "23",
                        subtitle: "Currently in inventory"
                    )

                    StatsCard(
                        icon: "💰",
                        title: "Money Saved",
                        value: "$47.50",
                        subtitle: "This month by reducing waste"
                    )

                    StatsCard(
                        icon: "♻️",
                        title: "Food Saved",
                        value: "8.2 lbs",
                        subtitle: "Prevented from waste this month"
                    )

                    StatsCard(
                        icon: "🎯",
                        title: "Efficiency",
                        value: "87%",
                        subtitle: "Items used before expiring"
                    )
                }
                .padding(.horizontal)
            }
        }
    }
}

struct StatsCard: View {
    let icon: String
    let title: String
    let value: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 16) {
            Text(icon)
                .font(.largeTitle)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)

                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)

                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
