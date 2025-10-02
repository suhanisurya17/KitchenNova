# 🍓 KitchenNova

A smart kitchen inventory management app built with SwiftUI that helps you track groceries, reduce food waste, and know what's in your fridge at all times.

## Features

### 🔐 Authentication
- Login page with email/password
- Google OAuth integration (coming soon)
- Secure logout from settings

### 📸 Receipt Scanning with OCR
- Take photos of grocery receipts
- Automatic text extraction using Apple Vision framework
- Smart item parsing and categorization
- Auto-detection of quantities (e.g., "2x Milk")
- Upload from photo library
- **Test mode** with sample receipt for easy testing

### 📦 Smart Inventory Management
- Automatic categorization into:
  - 🍓 Fruits
  - 🥬 Vegetables
  - 🥛 Dairy
  - 🥩 Meat
  - 🍞 Bakery
  - 🥤 Beverages
  - 🍿 Snacks
  - 📦 Other
- Auto-assigned storage locations (Fridge/Pantry/Counter)
- Estimated expiration dates based on product type
- Visual inventory with emojis

### ⚠️ Expiration Tracking
- Highlights items expiring soon
- Color-coded alerts (red for today, orange for 2+ days)
- Quick share feature for items about to expire

### 📊 Stats & Analytics
- Total items count
- Expiring soon alerts
- Usage tracking (coming soon)

### 👥 Community Features
- Share excess food with neighbors
- Reduce food waste together

### 🎨 Modern UI
- Clean, intuitive SwiftUI interface
- Dark mode support
- Smooth animations
- Bottom navigation bar

## Tech Stack

- **SwiftUI** - Modern declarative UI framework
- **Vision Framework** - OCR text recognition from receipts
- **Combine** - Reactive programming
- **UIKit Integration** - Camera and photo picker

## Coming Soon

- 🔥 Firebase/MongoDB authentication
- 🌐 Google OAuth login
- 🎨 3D fridge visualization showing item locations
- 📈 Enhanced analytics and insights
- 🔔 Push notifications for expiring items
- 📱 Widget support

## Installation

1. Clone the repository
```bash
git clone https://github.com/yourusername/KitchenNova.git
```

2. Open the project in Xcode
```bash
cd KitchenNova
open "Kitchen Nova.xcodeproj"
```

3. Build and run on simulator or device (iOS 15.0+)

## Permissions Required

Add these to your `Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to scan grocery receipts</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to upload receipt images</string>
```

## Testing OCR

Use the **🧪 Test with Sample Receipt** button to test the OCR functionality without needing a real receipt. It will generate and process a sample grocery receipt with 16+ items.

## Architecture

```
KitchenNova/
├── ContentView.swift           # Main navigation and app structure
├── LoginPage.swift             # Authentication UI
├── HomePage.swift              # Main dashboard with receipt scanning
├── InventoryPage.swift         # Full inventory view
├── CommunityPage.swift         # Food sharing community
├── StatsPage.swift             # Analytics and insights
├── SettingsPage.swift          # App settings and logout
├── NotificationsPage.swift     # Notification center
├── ReceiptScanner.swift        # OCR processing engine
├── CameraCapture.swift         # Camera integration
└── TestReceiptGenerator.swift  # Sample receipt generator
```

## How It Works

1. **Scan Receipt** - Take a photo or upload an image of your grocery receipt
2. **OCR Processing** - Vision framework extracts text from the image
3. **Smart Parsing** - Algorithm identifies item names, quantities, and filters out totals/dates
4. **Auto-Categorization** - Items are categorized using keyword matching
5. **Expiration Estimation** - Based on category, estimated shelf life is calculated
6. **Inventory Update** - Items are added to your digital inventory with location and emoji

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

MIT License - feel free to use this project for learning or personal use.

## Roadmap

- [ ] Firebase/MongoDB backend integration
- [ ] Cloud sync across devices
- [ ] 3D fridge visualization with RealityKit/SceneKit
- [ ] Recipe suggestions based on available ingredients
- [ ] Barcode scanning for manual item addition
- [ ] Shopping list generation
- [ ] Meal planning integration

---

Built with ❤️ using SwiftUI and Vision Framework
