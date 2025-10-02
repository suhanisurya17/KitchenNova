import SwiftUI

struct InventoryItem {
    let id = UUID()
    let name: String
    let emoji: String
    let location: String
    let quantity: Int
    let daysLeft: Int
}

struct HomePage: View {
    @StateObject private var receiptScanner = ReceiptScanner()
    @State private var showCamera = false
    @State private var showPhotoLibrary = false
    @State private var showAddModal = false
    @State private var capturedImage: UIImage?
    @State private var newItemName = ""
    @State private var selectedCategory = ""
    @State private var inventoryItems: [InventoryItem] = [
        InventoryItem(name: "Strawberries", emoji: "🍓", location: "Fridge", quantity: 1, daysLeft: 2),
        InventoryItem(name: "Avocados", emoji: "🥑", location: "Counter", quantity: 3, daysLeft: 0)
    ]

    private let categories = [
        ("fruits", "🍓 Fruits"),
        ("vegetables", "🥬 Vegetables"),
        ("dairy", "🥛 Dairy"),
        ("meat", "🥩 Meat"),
        ("bakery", "🍞 Bakery"),
        ("beverages", "🥤 Beverages"),
        ("snacks", "🍿 Snacks"),
        ("other", "📦 Other")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Summary cards
                HStack(spacing: 16) {
                    SummaryCard(icon: "💖", number: "6", label: "Total Items")
                    SummaryCard(icon: "⚠️", number: "2", label: "Expiring Soon")
                }
                .padding(.horizontal)

                // Items expiring soon
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle")
                            .foregroundColor(.orange)
                        Text("Items Expiring Soon!")
                            .font(.headline)
                            .fontWeight(.semibold)
                    }
                    .padding(.horizontal)

                    ForEach(inventoryItems.filter { $0.daysLeft <= 2 }, id: \.id) { item in
                        ExpiringItemRow(item: item)
                    }
                }
                .padding(.vertical)

                // My Kitchen Inventory
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("My Kitchen Inventory")
                            .font(.headline)
                            .fontWeight(.semibold)

                        Spacer()

                        Button(action: { showAddModal = true }) {
                            HStack {
                                Image(systemName: "plus")
                                Text("Add Item")
                            }
                            .foregroundColor(.blue)
                            .font(.subheadline)
                        }
                    }
                    .padding(.horizontal)

                    ForEach(inventoryItems, id: \.id) { item in
                        InventoryItemRow(item: item)
                    }
                }

                // Scan receipt section
                VStack(spacing: 16) {
                    Text("📸 Scan Your Receipt")
                        .font(.title2)
                        .fontWeight(.semibold)

                    Text("Take a photo of your grocery receipt to automatically add items to your inventory!")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    if receiptScanner.isProcessing {
                        VStack(spacing: 12) {
                            Image(systemName: "doc.text.viewfinder")
                                .font(.system(size: 48))
                                .foregroundColor(.blue)

                            Text("Processing receipt with OCR...")
                                .font(.subheadline)

                            ProgressView()
                        }
                        .frame(height: 120)
                    } else {
                        VStack(spacing: 12) {
                            Button("📸 Take Photo") {
                                showCamera = true
                            }
                            .buttonStyle(PrimaryButtonStyle())

                            Button("📁 Upload Photo") {
                                showPhotoLibrary = true
                            }
                            .buttonStyle(SecondaryButtonStyle())
                        }
                    }

                    Button("➕ Add Manually") {
                        showAddModal = true
                    }
                    .buttonStyle(SecondaryButtonStyle())

                    // Test button for simulator
                    Button("🧪 Test with Sample Receipt") {
                        let testReceipt = TestReceiptGenerator.generateSampleReceipt()
                        processReceiptImage(testReceipt)
                    }
                    .buttonStyle(TestButtonStyle())
                    .font(.caption)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                .padding(.bottom, 20) // Add extra padding for bottom navigation
            }
        }
        .sheet(isPresented: $showCamera) {
            ImagePicker(image: $capturedImage, isPresented: $showCamera, sourceType: .camera)
        }
        .sheet(isPresented: $showPhotoLibrary) {
            ImagePicker(image: $capturedImage, isPresented: $showPhotoLibrary, sourceType: .photoLibrary)
        }
        .sheet(isPresented: $showAddModal) {
            AddItemModal(
                itemName: $newItemName,
                selectedCategory: $selectedCategory,
                categories: categories,
                onAdd: handleAddItem,
                onCancel: { showAddModal = false }
            )
        }
        .onChange(of: capturedImage) { oldValue, newValue in
            if let image = newValue {
                processReceiptImage(image)
            }
        }
    }

    private func processReceiptImage(_ image: UIImage) {
        receiptScanner.scanReceipt(image: image) { scannedItems in
            // Convert scanned items to inventory items
            let newItems = scannedItems.map { scanned in
                InventoryItem(
                    name: scanned.name,
                    emoji: scanned.emoji,
                    location: scanned.location,
                    quantity: scanned.quantity,
                    daysLeft: scanned.daysUntilExpiration
                )
            }

            // Add to inventory
            inventoryItems.append(contentsOf: newItems)

            // Reset captured image
            capturedImage = nil
        }
    }

    private func handleAddItem() {
        if !newItemName.isEmpty {
            showAddModal = false
            newItemName = ""
            selectedCategory = ""
        }
    }
}

struct SummaryCard: View {
    let icon: String
    let number: String
    let label: String

    var body: some View {
        VStack(spacing: 8) {
            Text(icon)
                .font(.title)

            VStack(spacing: 2) {
                Text(number)
                    .font(.title2)
                    .fontWeight(.bold)

                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct ExpiringItemRow: View {
    let item: InventoryItem

    var body: some View {
        HStack(spacing: 12) {
            Text(item.emoji)
                .font(.title2)

            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Text(item.location)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(item.daysLeft == 0 ? "Expires Today!" : "\(item.daysLeft) days left")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(item.daysLeft == 0 ? .red : .orange)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(item.daysLeft == 0 ? Color.red.opacity(0.1) : Color.orange.opacity(0.1))
                    .cornerRadius(8)

                Button("📤 Share") {
                    // Handle share
                }
                .font(.caption)
                .foregroundColor(.blue)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
        .cornerRadius(8)
        .shadow(radius: 1)
        .padding(.horizontal)
    }
}

struct InventoryItemRow: View {
    let item: InventoryItem

    var body: some View {
        HStack(spacing: 12) {
            Text(item.emoji)
                .font(.title2)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Text("\(item.location) • Qty: \(item.quantity)")
                    .font(.caption)
                    .foregroundColor(.secondary)

                // Quantity bar
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 4)

                        Rectangle()
                            .fill(Color.blue)
                            .frame(width: geometry.size.width * 0.6, height: 4)
                    }
                }
                .frame(height: 4)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text("\(item.daysLeft) days left")
                    .font(.caption)
                    .foregroundColor(item.daysLeft <= 2 ? .orange : .secondary)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(6)

                Button("📤 Share") {
                    // Handle share
                }
                .font(.caption)
                .foregroundColor(.blue)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
        .cornerRadius(8)
        .shadow(radius: 1)
        .padding(.horizontal)
    }
}


struct AddItemModal: View {
    @Binding var itemName: String
    @Binding var selectedCategory: String
    let categories: [(String, String)]
    let onAdd: () -> Void
    let onCancel: () -> Void

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Item Name")
                        .font(.headline)

                    TextField("e.g., Fresh Strawberries", text: $itemName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Category")
                        .font(.headline)

                    Picker("Category", selection: $selectedCategory) {
                        Text("Select Category").tag("")
                        ForEach(categories, id: \.0) { category in
                            Text(category.1).tag(category.0)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                Spacer()

                HStack(spacing: 16) {
                    Button("Cancel") {
                        onCancel()
                    }
                    .buttonStyle(SecondaryButtonStyle())

                    Button("Add Item") {
                        onAdd()
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(itemName.isEmpty)
                }
            }
            .padding()
            .navigationTitle("➕ Add New Item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { onCancel() }
                }
            }
        }
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(.white)
            .padding()
            .background(Color.blue)
            .cornerRadius(8)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(.blue)
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(8)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
    }
}

struct TestButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(.purple)
            .padding(.vertical, 8)
            .padding(.horizontal, 12)
            .background(Color.purple.opacity(0.1))
            .cornerRadius(8)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
    }
}
