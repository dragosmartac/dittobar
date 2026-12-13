import AppKit

enum MenuBarIcon {
    static func makeImage() -> NSImage {
        let image = NSImage(size: NSSize(width: 18, height: 18), flipped: true) { _ in
            // A sheet with a turned-up corner, drawn on an 18-point canvas.
            let sheet = NSBezierPath()
            sheet.move(to: NSPoint(x: 3.5, y: 1))
            sheet.line(to: NSPoint(x: 14.5, y: 1))
            sheet.curve(to: NSPoint(x: 17, y: 3.5),
                       controlPoint1: NSPoint(x: 16, y: 1), controlPoint2: NSPoint(x: 17, y: 2))
            sheet.line(to: NSPoint(x: 17, y: 12))
            sheet.line(to: NSPoint(x: 13.5, y: 12))
            sheet.curve(to: NSPoint(x: 12, y: 13.5),
                       controlPoint1: NSPoint(x: 12.5, y: 12), controlPoint2: NSPoint(x: 12, y: 12.5))
            sheet.line(to: NSPoint(x: 12, y: 17))
            sheet.line(to: NSPoint(x: 3.5, y: 17))
            sheet.curve(to: NSPoint(x: 1, y: 14.5),
                       controlPoint1: NSPoint(x: 2, y: 17), controlPoint2: NSPoint(x: 1, y: 16))
            sheet.line(to: NSPoint(x: 1, y: 3.5))
            sheet.curve(to: NSPoint(x: 3.5, y: 1),
                       controlPoint1: NSPoint(x: 1, y: 2), controlPoint2: NSPoint(x: 2, y: 1))
            sheet.close()

            sheet.move(to: NSPoint(x: 13.5, y: 13.5))
            sheet.line(to: NSPoint(x: 17, y: 13.5))
            sheet.line(to: NSPoint(x: 13.5, y: 17))
            sheet.close()

            // Cut two comma-shaped ditto marks out of the sheet.
            for x: CGFloat in [4.5, 9.5] {
                sheet.move(to: NSPoint(x: x, y: 5))
                sheet.line(to: NSPoint(x: x + 3.5, y: 5))
                sheet.line(to: NSPoint(x: x + 3.5, y: 7.5))
                sheet.curve(to: NSPoint(x: x + 1, y: 11),
                           controlPoint1: NSPoint(x: x + 3.5, y: 9),
                           controlPoint2: NSPoint(x: x + 2, y: 10.5))
                sheet.line(to: NSPoint(x: x, y: 10))
                sheet.line(to: NSPoint(x: x + 1.5, y: 8))
                sheet.line(to: NSPoint(x: x, y: 8))
                sheet.close()
            }
            sheet.windingRule = .evenOdd
            NSColor.black.setFill()
            sheet.fill()
            return true
        }
        image.isTemplate = true
        image.accessibilityDescription = "DittoBar"
        return image
    }
}
