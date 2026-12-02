// Original typographic puzzles. Run from the repository root with Swift on macOS.
import AppKit

let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let ink = NSColor(calibratedRed: 0.12, green: 0.23, blue: 0.27, alpha: 1)
let coral = NSColor(calibratedRed: 0.83, green: 0.29, blue: 0.22, alpha: 1)
let paper = NSColor(calibratedRed: 0.99, green: 0.97, blue: 0.94, alpha: 1)

func text(_ value: String, _ rect: NSRect, size: CGFloat = 64, color: NSColor = ink) {
    let paragraph = NSMutableParagraphStyle()
    paragraph.alignment = .center
    (value as NSString).draw(in: rect, withAttributes: [
        .font: NSFont.systemFont(ofSize: size, weight: .bold),
        .foregroundColor: color, .paragraphStyle: paragraph
    ])
}

func panel(_ name: String, draw: () -> Void) throws {
    let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 1000, pixelsHigh: 600,
        bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
        colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
    paper.setFill()
    NSRect(x: 0, y: 0, width: 1000, height: 600).fill()
    ink.withAlphaComponent(0.15).setStroke()
    let frame = NSBezierPath(roundedRect: NSRect(x: 18, y: 18, width: 964, height: 564), xRadius: 30, yRadius: 30)
    frame.lineWidth = 3
    frame.stroke()
    text("LA IMAGEN ES LA PISTA", NSRect(x: 60, y: 490, width: 880, height: 50), size: 25, color: coral)
    draw()
    NSGraphicsContext.restoreGraphicsState()
    let png = bitmap.representation(using: .png, properties: [:])!
    for directory in ["Web/public/content", "Palabravo/Resources/Images"] {
        try png.write(to: root.appendingPathComponent("\(directory)/\(name)_board.png"))
    }
}

func blocks(_ words: [String]) {
    let width = words.count == 3 ? 220.0 : 320.0
    let gap = 80.0
    let total = width * Double(words.count) + gap * Double(words.count - 1)
    let start = (1000 - total) / 2
    for (index, word) in words.enumerated() {
        let x = start + Double(index) * (width + gap)
        ink.withAlphaComponent(0.06).setFill()
        NSBezierPath(roundedRect: NSRect(x: x, y: 220, width: width, height: 130), xRadius: 20, yRadius: 20).fill()
        text(word, NSRect(x: x, y: 246, width: width, height: 82), size: 57)
        if index < words.count - 1 {
            text("+", NSRect(x: x + width, y: 247, width: gap, height: 80), size: 54, color: coral)
        }
    }
}

try panel("rebus_soldado") { blocks(["SOL", "DADO"]) }
try panel("rebus_coliflor") { blocks(["COL", "I", "FLOR"]) }
try panel("rebus_girasol") { blocks(["GIRA", "SOL"]) }
try panel("rebus_espada") {
    text("ESPADA", NSRect(x: 50, y: 255, width: 330, height: 90), size: 54)
    text("TÚ", NSRect(x: 390, y: 255, width: 220, height: 90), size: 64, color: coral)
    text("PARED", NSRect(x: 620, y: 255, width: 330, height: 90), size: 54)
}
try panel("rebus_lineas") {
    ink.setStroke()
    let lines = NSBezierPath()
    lines.lineWidth = 7
    for y in [210.0, 370.0] {
        lines.move(to: NSPoint(x: 150, y: y))
        lines.line(to: NSPoint(x: 850, y: y))
    }
    lines.stroke()
    text("LEER", NSRect(x: 200, y: 250, width: 600, height: 90), color: coral)
}
try panel("rebus_tierra") {
    ink.withAlphaComponent(0.09).setFill()
    NSRect(x: 120, y: 150, width: 760, height: 120).fill()
    ink.setStroke()
    let ground = NSBezierPath()
    ground.lineWidth = 5
    ground.move(to: NSPoint(x: 120, y: 270))
    ground.line(to: NSPoint(x: 880, y: 270))
    ground.stroke()
    text("TIERRA", NSRect(x: 180, y: 175, width: 640, height: 80), size: 52)
    text("PIES", NSRect(x: 250, y: 269, width: 500, height: 95), color: coral)
}
