import SwiftUI

struct ProfileView: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            Color(UIColor.systemGroupedBackground)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    TopBarView()
                        .padding(.horizontal)
                        .padding(.top, 16)

                    ProfileCardView()
                        .padding(.horizontal)

                    DashboardView()
                        .padding(.horizontal)

                    PreferencesView()
                        .padding(.horizontal)

                    Spacer()
                        .frame(height: 100) // Space for bottom nav
                }
            }

            BottomNavBarView()
        }
    }
}

struct TopBarView: View {
    var body: some View {
        HStack {
            Button(action: {}) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                    .frame(width: 40, height: 40)
                    .background(Color(UIColor.secondarySystemBackground))
                    .clipShape(Circle())
            }

            Spacer()

            Text("Profile")
                .font(.headline)
                .fontWeight(.bold)

            Spacer()

            Button(action: {}) {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 16))
                    .foregroundColor(.primary)
                    .frame(width: 40, height: 40)
                    .background(Color(UIColor.secondarySystemBackground))
                    .clipShape(Circle())
            }
        }
    }
}

struct ProfileCardView: View {
    var body: some View {
        VStack(spacing: 16) {
            ZStack(alignment: .bottomTrailing) {
                // Profile Image Placeholder
                Circle()
                    .fill(Color.orange.opacity(0.3))
                    .frame(width: 100, height: 100)
                    .overlay(
                        Image(systemName: "person.fill")
                            .resizable()
                            .scaledToFit()
                            .padding()
                            .foregroundColor(.orange)
                    )
                    .clipShape(Circle())
                    .overlay(
                        Circle().stroke(Color.white, lineWidth: 4)
                    )
                    .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)

                Button(action: {}) {
                    Image(systemName: "pencil")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 28, height: 28)
                        .background(Color.blue)
                        .clipShape(Circle())
                        .overlay(
                            Circle().stroke(Color.white, lineWidth: 2)
                        )
                }
                .offset(x: -4, y: -4)
            }

            VStack(spacing: 8) {
                Text("Alex Morgan")
                    .font(.title2)
                    .fontWeight(.bold)

                HStack(spacing: 4) {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundColor(.blue)
                        .font(.system(size: 14))
                    Text("Pro Member")
                        .font(.footnote)
                        .fontWeight(.medium)
                        .foregroundColor(.blue)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.blue.opacity(0.1))
                .clipShape(Capsule())
            }

            Divider()
                .padding(.vertical, 8)

            HStack {
                VStack(spacing: 4) {
                    Text("2.4k")
                        .font(.title3)
                        .fontWeight(.bold)
                    Text("TASKS")
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)

                Divider()
                    .frame(height: 30)

                VStack(spacing: 4) {
                    Text("85%")
                        .font(.title3)
                        .fontWeight(.bold)
                    Text("EFFICIENCY")
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)

                Divider()
                    .frame(height: 30)

                VStack(spacing: 4) {
                    Text("14")
                        .font(.title3)
                        .fontWeight(.bold)
                    Text("STREAK")
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(24)
        .background(Color(UIColor.systemBackground))
        .cornerRadius(24)
        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}

struct DashboardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("DASHBOARD")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.secondary)

            HStack(spacing: 16) {
                // Productivity Card
                VStack(alignment: .leading) {
                    HStack {
                        Image(systemName: "bolt.fill")
                            .foregroundColor(.blue)
                            .frame(width: 32, height: 32)
                            .background(Color.white)
                            .cornerRadius(8)

                        Spacer()

                        Text("+12%")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.white)
                            .clipShape(Capsule())
                    }

                    Spacer()

                    Text("Productivity")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text("High")
                        .font(.title3)
                        .fontWeight(.bold)
                }
                .padding()
                .frame(height: 130)
                .frame(maxWidth: .infinity)
                .background(Color.blue.opacity(0.05))
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.blue.opacity(0.1), lineWidth: 1)
                )

                // Saved Time Card
                VStack(alignment: .leading) {
                    HStack {
                        Image(systemName: "clock.fill")
                            .foregroundColor(.purple)
                            .frame(width: 32, height: 32)
                            .background(Color.white)
                            .cornerRadius(8)

                        Spacer()
                    }

                    Spacer()

                    Text("Saved Time")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text("4h 30m")
                        .font(.title3)
                        .fontWeight(.bold)
                }
                .padding()
                .frame(height: 130)
                .frame(maxWidth: .infinity)
                .background(Color.purple.opacity(0.05))
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.purple.opacity(0.1), lineWidth: 1)
                )
            }
        }
    }
}

struct PreferencesView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("PREFERENCES")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.secondary)

            VStack(spacing: 0) {
                PreferenceRow(icon: "person.fill", title: "Account Info", subtitle: "Email, Phone, Bio")
                Divider()
                    .padding(.leading, 64)
                PreferenceRow(icon: "bell.fill", title: "Notifications", subtitle: "Push, Email, Digest")
                Divider()
                    .padding(.leading, 64)
                PreferenceRow(icon: "lock.fill", title: "Security", subtitle: "Password, 2FA")
            }
            .background(Color(UIColor.systemBackground))
            .cornerRadius(20)
            .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)

            Button(action: {}) {
                Text("Log Out")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.red)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.red.opacity(0.05))
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.red.opacity(0.1), lineWidth: 1)
                    )
            }
            .padding(.top, 8)
        }
    }
}

struct PreferenceRow: View {
    var icon: String
    var title: String
    var subtitle: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(.secondary)
                .frame(width: 40, height: 40)
                .background(Color(UIColor.secondarySystemBackground))
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(Color(UIColor.tertiaryLabel))
        }
        .padding(16)
    }
}

struct BottomNavBarView: View {
    var body: some View {
        HStack {
            Spacer()
            BottomNavItem(icon: "square.grid.2x2", isActive: false)
            Spacer()
            BottomNavItem(icon: "bubble.left.fill", isActive: false)
            Spacer()
            BottomNavItem(icon: "person.crop.circle.fill", isActive: true)
            Spacer()
            BottomNavItem(icon: "square.grid.3x3.fill", isActive: false)
            Spacer()
        }
        .padding(.top, 16)
        .padding(.bottom, 32)
        .background(
            Color.white.opacity(0.9)
                .blur(radius: 20)
                .background(Color.white)
        )
        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: -5)
    }
}

struct BottomNavItem: View {
    var icon: String
    var isActive: Bool

    var body: some View {
        VStack(spacing: 4) {
            if isActive {
                Capsule()
                    .fill(Color.blue)
                    .frame(width: 24, height: 4)
                    .offset(y: -20)
            }

            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(isActive ? .blue : .gray.opacity(0.6))
                .padding(8)
                .background(isActive ? Color.blue.opacity(0.1) : Color.clear)
                .cornerRadius(12)
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
    }
}
