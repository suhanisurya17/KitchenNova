import SwiftUI

struct LoginPage: View {
    @Binding var isLoggedIn: Bool
    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            // Logo and title
            VStack(spacing: 12) {
                Text("🍓")
                    .font(.system(size: 80))

                Text("KitchenNova")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Welcome back!")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding(.bottom, 40)

            // Login form
            VStack(spacing: 16) {
                // Email field
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundColor(.blue)
                            .frame(width: 24)

                        TextField("Email", text: $email)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }

                // Password field
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "lock.fill")
                            .foregroundColor(.blue)
                            .frame(width: 24)

                        if showPassword {
                            TextField("Password", text: $password)
                        } else {
                            SecureField("Password", text: $password)
                        }

                        Button(action: { showPassword.toggle() }) {
                            Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }

                // Forgot password
                HStack {
                    Spacer()
                    Button("Forgot Password?") {
                        // Handle forgot password
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                }
            }
            .padding(.horizontal)

            // Login button
            Button(action: handleLogin) {
                Text("Log In")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(email.isEmpty || password.isEmpty ? Color.gray : Color.blue)
                    .cornerRadius(12)
            }
            .disabled(email.isEmpty || password.isEmpty)
            .padding(.horizontal)
            .padding(.top, 8)

            // Divider
            HStack {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 1)

                Text("or")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 8)

                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 1)
            }
            .padding(.horizontal)
            .padding(.top, 8)

            // Social login buttons
            VStack(spacing: 12) {
                SocialLoginButton(icon: "🍎", title: "Continue with Apple", backgroundColor: Color.black)
                SocialLoginButton(icon: "🌐", title: "Continue with Google", backgroundColor: Color(.systemGray6))
            }
            .padding(.horizontal)

            Spacer()

            // Sign up section
            HStack(spacing: 4) {
                Text("Don't have an account?")
                    .foregroundColor(.secondary)

                Button("Sign Up") {
                    // Handle sign up
                }
                .foregroundColor(.blue)
                .fontWeight(.semibold)
            }
            .font(.subheadline)
            .padding(.bottom)
        }
    }

    private func handleLogin() {
        // Simple login - in production you'd validate credentials
        if !email.isEmpty && !password.isEmpty {
            isLoggedIn = true
        }
    }
}

struct SocialLoginButton: View {
    let icon: String
    let title: String
    let backgroundColor: Color

    var body: some View {
        Button(action: {
            // Handle social login
        }) {
            HStack {
                Text(icon)
                    .font(.title3)

                Text(title)
                    .fontWeight(.medium)
                    .foregroundColor(backgroundColor == .black ? .white : .primary)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(backgroundColor)
            .cornerRadius(12)
        }
    }
}
