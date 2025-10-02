import SwiftUI

struct SettingsPage: View {
    @Binding var darkMode: Bool
    @Binding var isLoggedIn: Bool

    var body: some View {
        VStack(spacing: 20) {
            Text("⚙️ Settings")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top)

            VStack(spacing: 16) {
                // Dark mode toggle
                HStack {
                    Image(systemName: "moon.circle.fill")
                        .foregroundColor(.blue)
                        .font(.title2)

                    Text("Dark Mode")
                        .font(.headline)

                    Spacer()

                    Toggle("", isOn: $darkMode)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

                // Other settings placeholders
                SettingsRow(icon: "bell", title: "Notifications", hasToggle: false)
                SettingsRow(icon: "person.circle", title: "Profile", hasToggle: false)
                SettingsRow(icon: "questionmark.circle", title: "Help & Support", hasToggle: false)
                SettingsRow(icon: "info.circle", title: "About", hasToggle: false)
            }
            .padding(.horizontal)

            Spacer()

            // Logout button
            Button(action: handleLogout) {
                HStack {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                        .font(.title3)

                    Text("Log Out")
                        .fontWeight(.semibold)
                }
                .foregroundColor(.red)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(12)
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
    }

    private func handleLogout() {
        isLoggedIn = false
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let hasToggle: Bool

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .font(.title2)
                .frame(width: 30)

            Text(title)
                .font(.headline)

            Spacer()

            if hasToggle {
                Toggle("", isOn: .constant(false))
            } else {
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .font(.caption)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
