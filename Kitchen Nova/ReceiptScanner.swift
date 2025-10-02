import SwiftUI
import Vision
import UIKit
import Combine

class ReceiptScanner: ObservableObject {
    @Published var scannedItems: [ScannedItem] = []
    @Published var isProcessing = false

    func scanReceipt(image: UIImage, completion: @escaping ([ScannedItem]) -> Void) {
        guard let cgImage = image.cgImage else {
            completion([])
            return
        }

        isProcessing = true

        let request = VNRecognizeTextRequest { [weak self] request, error in
            guard let self = self else { return }

            if let error = error {
                print("OCR Error: \(error.localizedDescription)")
                DispatchQueue.main.async {
                    self.isProcessing = false
                    completion([])
                }
                return
            }

            guard let observations = request.results as? [VNRecognizedTextObservation] else {
                DispatchQueue.main.async {
                    self.isProcessing = false
                    completion([])
                }
                return
            }

            let recognizedLines = observations.compactMap { observation in
                observation.topCandidates(1).first?.string
            }

            // Parse the receipt text
            let items = self.parseReceiptText(recognizedLines)

            DispatchQueue.main.async {
                self.scannedItems = items
                self.isProcessing = false
                completion(items)
            }
        }

        request.recognitionLevel = .accurate
        request.usesLanguageCorrection = true

        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])

        DispatchQueue.global(qos: .userInitiated).async {
            try? handler.perform([request])
        }
    }

    private func parseReceiptText(_ lines: [String]) -> [ScannedItem] {
        var items: [ScannedItem] = []

        // Common grocery keywords to filter out
        let skipKeywords = ["total", "subtotal", "tax", "card", "cash", "change", "thank", "receipt", "store", "date", "time", "visa", "mastercard", "debit", "credit"]

        for line in lines {
            let lowercased = line.lowercased()

            // Skip if line contains skip keywords
            if skipKeywords.contains(where: { lowercased.contains($0) }) {
                continue
            }

            // Skip if line is too short or just numbers
            if line.count < 3 || line.allSatisfy({ $0.isNumber || $0.isWhitespace || $0 == "." || $0 == "$" }) {
                continue
            }

            // Try to extract item name and quantity
            let parsed = extractItemDetails(from: line)

            if !parsed.name.isEmpty {
                items.append(parsed)
            }
        }

        return items
    }

    private func extractItemDetails(from line: String) -> ScannedItem {
        var itemName = line
        var quantity = 1

        // Remove price patterns ($X.XX or X.XX at end)
        itemName = itemName.replacingOccurrences(of: #"\$?\d+\.\d{2}\s*$"#, with: "", options: .regularExpression)

        // Extract quantity patterns like "2x", "x2", "2 x"
        let quantityPattern = #"(\d+)\s*[xX×]"#
        if let match = itemName.range(of: quantityPattern, options: .regularExpression) {
            let quantityStr = itemName[match].replacingOccurrences(of: #"[xX×\s]"#, with: "", options: .regularExpression)
            quantity = Int(quantityStr) ?? 1
            itemName = itemName.replacingOccurrences(of: quantityPattern, with: "", options: .regularExpression)
        }

        // Clean up item name
        itemName = itemName.trimmingCharacters(in: .whitespacesAndNewlines)

        // Categorize and get expiration estimate
        let category = categorizeItem(itemName)
        let daysUntilExpiration = estimateExpiration(for: category)
        let location = determineLocation(for: category)
        let emoji = getEmoji(for: category)

        return ScannedItem(
            name: itemName,
            quantity: quantity,
            category: category,
            daysUntilExpiration: daysUntilExpiration,
            location: location,
            emoji: emoji
        )
    }

    private func categorizeItem(_ name: String) -> String {
        let lowercased = name.lowercased()

        // Fruits
        if lowercased.contains("apple") || lowercased.contains("banana") || lowercased.contains("orange") ||
           lowercased.contains("strawber") || lowercased.contains("grape") || lowercased.contains("berry") ||
           lowercased.contains("peach") || lowercased.contains("pear") || lowercased.contains("mango") {
            return "fruits"
        }

        // Vegetables
        if lowercased.contains("lettuce") || lowercased.contains("tomato") || lowercased.contains("carrot") ||
           lowercased.contains("broccoli") || lowercased.contains("spinach") || lowercased.contains("pepper") ||
           lowercased.contains("onion") || lowercased.contains("potato") || lowercased.contains("cucumber") {
            return "vegetables"
        }

        // Dairy
        if lowercased.contains("milk") || lowercased.contains("cheese") || lowercased.contains("yogurt") ||
           lowercased.contains("butter") || lowercased.contains("cream") || lowercased.contains("dairy") {
            return "dairy"
        }

        // Meat
        if lowercased.contains("chicken") || lowercased.contains("beef") || lowercased.contains("pork") ||
           lowercased.contains("turkey") || lowercased.contains("fish") || lowercased.contains("salmon") ||
           lowercased.contains("steak") || lowercased.contains("meat") {
            return "meat"
        }

        // Bakery
        if lowercased.contains("bread") || lowercased.contains("bagel") || lowercased.contains("roll") ||
           lowercased.contains("bun") || lowercased.contains("muffin") || lowercased.contains("croissant") {
            return "bakery"
        }

        // Beverages
        if lowercased.contains("juice") || lowercased.contains("soda") || lowercased.contains("water") ||
           lowercased.contains("coffee") || lowercased.contains("tea") || lowercased.contains("drink") {
            return "beverages"
        }

        // Snacks
        if lowercased.contains("chip") || lowercased.contains("cookie") || lowercased.contains("cracker") ||
           lowercased.contains("candy") || lowercased.contains("popcorn") || lowercased.contains("snack") {
            return "snacks"
        }

        return "other"
    }

    private func estimateExpiration(for category: String) -> Int {
        switch category {
        case "fruits":
            return 5 // 5 days for fresh fruits
        case "vegetables":
            return 7 // 7 days for vegetables
        case "dairy":
            return 7 // 7 days for dairy
        case "meat":
            return 3 // 3 days for fresh meat
        case "bakery":
            return 4 // 4 days for bread products
        case "beverages":
            return 30 // 30 days for beverages
        case "snacks":
            return 60 // 60 days for packaged snacks
        default:
            return 14 // 14 days default
        }
    }

    private func determineLocation(for category: String) -> String {
        switch category {
        case "fruits", "vegetables", "dairy", "meat":
            return "Fridge"
        case "bakery":
            return "Counter"
        case "beverages":
            return "Fridge"
        case "snacks":
            return "Pantry"
        default:
            return "Pantry"
        }
    }

    private func getEmoji(for category: String) -> String {
        switch category {
        case "fruits":
            return "🍓"
        case "vegetables":
            return "🥬"
        case "dairy":
            return "🥛"
        case "meat":
            return "🥩"
        case "bakery":
            return "🍞"
        case "beverages":
            return "🥤"
        case "snacks":
            return "🍿"
        default:
            return "📦"
        }
    }
}

struct ScannedItem: Identifiable {
    let id = UUID()
    let name: String
    let quantity: Int
    let category: String
    let daysUntilExpiration: Int
    let location: String
    let emoji: String
}
