import SwiftUI

struct NotificationsPage: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("🔔 Notifications")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.top)

                VStack(spacing: 12) {
                    NotificationRow(
                        icon: "⚠️",
                        title: "Strawberries expiring soon",
                        subtitle: "Expires in 2 days",
                        time: "2 hours ago"
                    )

                    NotificationRow(
                        icon: "🥑",
                        title: "Avocados expire today",
                        subtitle: "Use them now!",
                        time: "5 hours ago"
                    )

                    NotificationRow(
                        icon: "📸",
                        title: "Receipt processed successfully",
                        subtitle: "5 items added to inventory",
                        time: "1 day ago"
                    )
                }
                .padding(.horizontal)
            }
        }
    }
}

struct NotificationRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let time: String

    var body: some View {
        HStack(spacing: 12) {
            Text(icon)
                .font(.title2)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text(time)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
