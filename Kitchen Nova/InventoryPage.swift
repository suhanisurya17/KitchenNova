import SwiftUI

struct InventoryPage: View {
    @State private var searchText = ""
    @State private var selectedCategory = "All"

    private let categories = ["All", "🍓 Fruits", "🥬 Vegetables", "🥛 Dairy", "🥩 Meat", "🍞 Bakery"]

    private let inventoryItems = [
        InventoryItem(name: "Strawberries", emoji: "🍓", location: "Fridge", quantity: 1, daysLeft: 2),
        InventoryItem(name: "Spinach", emoji: "🥬", location: "Fridge", quantity: 2, daysLeft: 5),
        InventoryItem(name: "Carrots", emoji: "🥕", location: "Fridge", quantity: 6, daysLeft: 10),
        InventoryItem(name: "Whole Grain Bread", emoji: "🍞", location: "Pantry", quantity: 1, daysLeft: 7),
        InventoryItem(name: "Almond Milk", emoji: "🥛", location: "Fridge", quantity: 1, daysLeft: 14)
    ]

    var filteredItems: [InventoryItem] {
        inventoryItems.filter { item in
            let matchesSearch = searchText.isEmpty || item.name.localizedCaseInsensitiveContains(searchText)
            let matchesCategory = selectedCategory == "All" || item.emoji.contains(selectedCategory.first ?? Character(""))
            return matchesSearch && matchesCategory
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Search and filter section
            VStack(spacing: 12) {
                // Search bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)

                    TextField("Search inventory...", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)

                // Category filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(categories, id: \.self) { category in
                            Button(category) {
                                selectedCategory = category
                            }
                            .foregroundColor(selectedCategory == category ? .white : .primary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(selectedCategory == category ? Color.blue : Color(.systemGray6))
                            .cornerRadius(20)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)

            // Inventory list
            if filteredItems.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "archivebox")
                        .font(.system(size: 48))
                        .foregroundColor(.gray)

                    Text("No items found")
                        .font(.headline)
                        .foregroundColor(.gray)

                    if !searchText.isEmpty {
                        Text("Try adjusting your search")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(filteredItems, id: \.id) { item in
                            InventoryItemCard(item: item)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Inventory")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct InventoryItemCard: View {
    let item: InventoryItem
    @State private var showDetails = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 16) {
                Text(item.emoji)
                    .font(.largeTitle)

                VStack(alignment: .leading, spacing: 4) {
                    Text(item.name)
                        .font(.headline)
                        .fontWeight(.semibold)

                    HStack {
                        Image(systemName: "location")
                            .foregroundColor(.secondary)
                            .font(.caption)
                        Text(item.location)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("Qty: \(item.quantity)")
                        .font(.subheadline)
                        .fontWeight(.medium)

                    Text("\(item.daysLeft) days left")
                        .font(.caption)
                        .foregroundColor(item.daysLeft <= 3 ? .red : item.daysLeft <= 7 ? .orange : .green)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background((item.daysLeft <= 3 ? Color.red : item.daysLeft <= 7 ? Color.orange : Color.green).opacity(0.1))
                        .cornerRadius(6)
                }
            }

            // Freshness bar
            VStack(alignment: .leading, spacing: 4) {
                Text("Freshness")
                    .font(.caption)
                    .foregroundColor(.secondary)

                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 6)
                            .cornerRadius(3)

                        Rectangle()
                            .fill(item.daysLeft <= 3 ? Color.red : item.daysLeft <= 7 ? Color.orange : Color.green)
                            .frame(width: geometry.size.width * min(Double(item.daysLeft) / 14.0, 1.0), height: 6)
                            .cornerRadius(3)
                    }
                }
                .frame(height: 6)
            }

            // Action buttons
            HStack(spacing: 16) {
                Button(action: { showDetails = true }) {
                    HStack {
                        Image(systemName: "info.circle")
                        Text("Details")
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                }

                Spacer()

                Button(action: {}) {
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                        Text("Share")
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                }

                Button(action: {}) {
                    HStack {
                        Image(systemName: "pencil")
                        Text("Edit")
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
        .sheet(isPresented: $showDetails) {
            ItemDetailView(item: item)
        }
    }
}

struct ItemDetailView: View {
    let item: InventoryItem
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                // Item header
                VStack(spacing: 16) {
                    Text(item.emoji)
                        .font(.system(size: 80))

                    Text(item.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                }

                // Item details
                VStack(spacing: 16) {
                    DetailRow(icon: "location", title: "Location", value: item.location)
                    DetailRow(icon: "number", title: "Quantity", value: "\(item.quantity)")
                    DetailRow(icon: "calendar", title: "Days Remaining", value: "\(item.daysLeft) days")
                    DetailRow(icon: "thermometer", title: "Storage", value: item.location == "Fridge" ? "Refrigerated" : "Room Temperature")
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

                Spacer()

                // Action buttons
                VStack(spacing: 12) {
                    Button("Share with Community") {
                        // Handle share
                    }
                    .buttonStyle(PrimaryButtonStyle())

                    Button("Edit Item") {
                        // Handle edit
                    }
                    .buttonStyle(SecondaryButtonStyle())

                    Button("Remove from Inventory") {
                        // Handle remove
                    }
                    .foregroundColor(.red)
                }
            }
            .padding()
            .navigationTitle("Item Details")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(trailing: Button("Done") { dismiss() })
        }
    }
}

struct DetailRow: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)

            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)

            Spacer()

            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
        }
    }
}
