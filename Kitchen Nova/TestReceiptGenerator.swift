import SwiftUI
import UIKit

class TestReceiptGenerator {
    static func generateSampleReceipt() -> UIImage {
        let width: CGFloat = 400
        let height: CGFloat = 800

        let renderer = UIGraphicsImageRenderer(size: CGSize(width: width, height: height))

        let image = renderer.image { context in
            // Background
            UIColor.white.setFill()
            context.fill(CGRect(x: 0, y: 0, width: width, height: height))

            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .center

            let titleAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.boldSystemFont(ofSize: 24),
                .foregroundColor: UIColor.black,
                .paragraphStyle: paragraphStyle
            ]

            let itemAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 16),
                .foregroundColor: UIColor.black
            ]

            let smallAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 12),
                .foregroundColor: UIColor.gray
            ]

            var yPosition: CGFloat = 40

            // Store name
            "FRESH MARKET".draw(at: CGPoint(x: 100, y: yPosition), withAttributes: titleAttributes)
            yPosition += 35

            "123 Main Street".draw(at: CGPoint(x: 120, y: yPosition), withAttributes: smallAttributes)
            yPosition += 20

            "Date: 10/01/2025  Time: 14:32".draw(at: CGPoint(x: 90, y: yPosition), withAttributes: smallAttributes)
            yPosition += 40

            // Draw line
            let line = UIBezierPath()
            line.move(to: CGPoint(x: 20, y: yPosition))
            line.addLine(to: CGPoint(x: 380, y: yPosition))
            UIColor.black.setStroke()
            line.stroke()
            yPosition += 30

            // Items
            let items = [
                ("Strawberries", "1", "$4.99"),
                ("Bananas 2lb", "1", "$2.49"),
                ("Organic Milk", "1", "$5.99"),
                ("Chicken Breast", "1", "$8.99"),
                ("Whole Wheat Bread", "1", "$3.49"),
                ("Romaine Lettuce", "1", "$2.99"),
                ("Cherry Tomatoes", "1", "$3.99"),
                ("Avocados 2x", "1", "$4.99"),
                ("Greek Yogurt", "2", "$7.98"),
                ("Orange Juice", "1", "$4.49"),
                ("Cheddar Cheese", "1", "$6.99"),
                ("Baby Carrots", "1", "$2.49"),
                ("Fresh Salmon", "1", "$12.99"),
                ("Apples 3lb", "1", "$5.99"),
                ("Potato Chips", "1", "$3.99"),
                ("Sparkling Water 6pk", "1", "$5.99")
            ]

            for item in items {
                let itemText = "\(item.0)"
                let priceText = "\(item.2)"

                itemText.draw(at: CGPoint(x: 30, y: yPosition), withAttributes: itemAttributes)
                priceText.draw(at: CGPoint(x: 320, y: yPosition), withAttributes: itemAttributes)
                yPosition += 30
            }

            // Draw line
            yPosition += 10
            let line2 = UIBezierPath()
            line2.move(to: CGPoint(x: 20, y: yPosition))
            line2.addLine(to: CGPoint(x: 380, y: yPosition))
            UIColor.black.setStroke()
            line2.stroke()
            yPosition += 25

            // Totals
            "Subtotal".draw(at: CGPoint(x: 30, y: yPosition), withAttributes: itemAttributes)
            "$88.81".draw(at: CGPoint(x: 320, y: yPosition), withAttributes: itemAttributes)
            yPosition += 25

            "Tax".draw(at: CGPoint(x: 30, y: yPosition), withAttributes: itemAttributes)
            "$7.10".draw(at: CGPoint(x: 320, y: yPosition), withAttributes: itemAttributes)
            yPosition += 25

            let boldAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.boldSystemFont(ofSize: 18),
                .foregroundColor: UIColor.black
            ]

            "TOTAL".draw(at: CGPoint(x: 30, y: yPosition), withAttributes: boldAttributes)
            "$95.91".draw(at: CGPoint(x: 310, y: yPosition), withAttributes: boldAttributes)
            yPosition += 40

            // Payment info
            "Visa ending in 1234".draw(at: CGPoint(x: 110, y: yPosition), withAttributes: smallAttributes)
            yPosition += 25

            "Thank you for shopping!".draw(at: CGPoint(x: 100, y: yPosition), withAttributes: smallAttributes)
        }

        return image
    }
}
