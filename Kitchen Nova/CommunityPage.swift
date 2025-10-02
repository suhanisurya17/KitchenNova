import SwiftUI

struct CommunityPage: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("🤝 Community Sharing")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.top)

                Text("Connect with neighbors to share surplus food and reduce waste!")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                // Community features placeholder
                VStack(spacing: 16) {
                    CommunityFeatureCard(
                        icon: "🍎",
                        title: "Share Surplus",
                        description: "Post items you have extra of"
                    )

                    CommunityFeatureCard(
                        icon: "🔍",
                        title: "Find Items",
                        description: "Search for items you need"
                    )

                    CommunityFeatureCard(
                        icon: "🌱",
                        title: "Reduce Waste",
                        description: "Help prevent food from going to waste"
                    )
                }
                .padding(.horizontal)
            }
        }
    }
}

struct CommunityFeatureCard: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: 16) {
            Text(icon)
                .font(.largeTitle)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)

                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
