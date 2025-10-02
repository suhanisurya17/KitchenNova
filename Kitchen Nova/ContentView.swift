import SwiftUI

enum PageType {
    case home, inventory, community, stats, settings, notifications
}

struct ContentView: View {
    @State private var currentPage: PageType = .home
    @AppStorage("darkMode") private var darkMode = false
    @State private var notificationCount = 3
    @State private var isLoggedIn = false

    var body: some View {
        if isLoggedIn {
            NavigationView {
                VStack(spacing: 0) {
                    headerSection
                    mainContentSection
                    bottomNavigationSection
                }
            }
        } else {
            LoginPage(isLoggedIn: $isLoggedIn)
        }
    }

    private var headerSection: some View {
        HStack {
            Text("🍓 KitchenNova")
                .font(.title)
                .padding()

            Spacer()

            Button("🔔") { currentPage = .notifications }
            Button("⚙️") { currentPage = .settings }
        }
        .padding(.horizontal)
    }

    private var mainContentSection: some View {
        Group {
            switch currentPage {
            case .home:
                HomePage()
            case .inventory:
                InventoryPage()
            case .community:
                CommunityPage()
            case .stats:
                StatsPage()
            case .settings:
                SettingsPage(darkMode: $darkMode, isLoggedIn: $isLoggedIn)
            case .notifications:
                NotificationsPage()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var bottomNavigationSection: some View {
        HStack(spacing: 0) {
            navButton(for: .home, icon: "house.fill", title: "Home")
            navButton(for: .inventory, icon: "archivebox.fill", title: "Inventory")
            navButton(for: .community, icon: "hand.raised.fill", title: "Community")
            navButton(for: .stats, icon: "chart.bar.fill", title: "Stats")
        }
        .padding()
        .background(Color(.systemBackground))
        .overlay(Rectangle().frame(height: 1).foregroundColor(.gray.opacity(0.3)), alignment: .top)
    }

    private func navButton(for page: PageType, icon: String, title: String) -> some View {
        Button(action: { currentPage = page }) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(currentPage == page ? .blue : .gray)

                Text(title)
                    .font(.caption)
                    .foregroundColor(currentPage == page ? .blue : .gray)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}
