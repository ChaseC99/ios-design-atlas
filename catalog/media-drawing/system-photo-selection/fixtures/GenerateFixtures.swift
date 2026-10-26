import AppKit
import ImageIO
import UniformTypeIdentifiers

// Original geometric artwork for the Atlas photo-picker fixture library.
// Run: swift GenerateFixtures.swift
// No randomness, fonts, external images, or timestamps are used.
private let width = 1200
private let height = 1600
private let output = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
private let colorSpace = CGColorSpace(name: CGColorSpace.sRGB)!

private func color(_ hex: UInt32) -> CGColor {
    CGColor(colorSpace: colorSpace, components: [
        CGFloat((hex >> 16) & 0xff) / 255,
        CGFloat((hex >> 8) & 0xff) / 255,
        CGFloat(hex & 0xff) / 255,
        1
    ])!
}

private func polygon(_ context: CGContext, _ points: [(CGFloat, CGFloat)], _ hex: UInt32) {
    context.beginPath()
    context.move(to: CGPoint(x: points[0].0, y: points[0].1))
    for point in points.dropFirst() { context.addLine(to: CGPoint(x: point.0, y: point.1)) }
    context.closePath()
    context.setFillColor(color(hex))
    context.fillPath()
}

private func disc(_ context: CGContext, x: CGFloat, y: CGFloat, radius: CGFloat, _ hex: UInt32) {
    context.setFillColor(color(hex))
    context.fillEllipse(in: CGRect(x: x - radius, y: y - radius, width: radius * 2, height: radius * 2))
}

private func gradient(_ context: CGContext, bottom: UInt32, top: UInt32) {
    let value = CGGradient(colorsSpace: colorSpace, colors: [color(bottom), color(top)] as CFArray, locations: [0, 1])!
    context.drawLinearGradient(value, start: .zero, end: CGPoint(x: 0, y: height), options: [])
}

private func wave(_ context: CGContext, from start: CGPoint, control1: CGPoint, control2: CGPoint, to end: CGPoint, _ hex: UInt32) {
    context.beginPath()
    context.move(to: start)
    context.addCurve(to: end, control1: control1, control2: control2)
    context.addLine(to: CGPoint(x: 1200, y: 0))
    context.addLine(to: .zero)
    context.closePath()
    context.setFillColor(color(hex))
    context.fillPath()
}

private func harbor(_ context: CGContext) {
    gradient(context, bottom: 0xF4D7B8, top: 0xE8A18F)
    disc(context, x: 865, y: 1210, radius: 138, 0xFFF1CF)
    polygon(context, [(0, 790), (0, 940), (260, 1120), (640, 815), (910, 960), (1200, 850), (1200, 790)], 0xC47778)
    context.setFillColor(color(0x77B5B9))
    context.fill(CGRect(x: 0, y: 0, width: 1200, height: 810))
    wave(context, from: CGPoint(x: 0, y: 500), control1: CGPoint(x: 390, y: 700), control2: CGPoint(x: 750, y: 390), to: CGPoint(x: 1200, y: 600), 0x4C959D)
    wave(context, from: CGPoint(x: 0, y: 190), control1: CGPoint(x: 300, y: 440), control2: CGPoint(x: 710, y: 100), to: CGPoint(x: 1200, y: 330), 0x276B78)
    polygon(context, [(705, 630), (889, 630), (855, 588), (743, 588)], 0x154E61)
    context.setFillColor(color(0x154E61))
    context.fill(CGRect(x: 786, y: 637, width: 7, height: 216))
    polygon(context, [(777, 843), (777, 652), (675, 652)], 0xFFF1CF)
    polygon(context, [(803, 799), (803, 652), (878, 652)], 0xF0B096)
    context.setStrokeColor(color(0xB2D2CD))
    context.setLineWidth(7)
    context.setLineCap(.round)
    for (x, y, length) in [(130.0, 720.0, 126.0), (375, 640, 84), (900, 465, 137), (550, 285, 92)] {
        context.move(to: CGPoint(x: x, y: y))
        context.addLine(to: CGPoint(x: x + length, y: y))
        context.strokePath()
    }
}

private func tree(_ context: CGContext, x: CGFloat, y: CGFloat, scale: CGFloat, _ hex: UInt32) {
    context.saveGState()
    context.translateBy(x: x, y: y)
    context.scaleBy(x: scale, y: scale)
    context.setFillColor(color(0x234F51))
    context.fill(CGRect(x: -12, y: 0, width: 24, height: 210))
    polygon(context, [(-128, 78), (0, 340), (128, 78)], hex)
    polygon(context, [(-102, 192), (0, 425), (102, 192)], hex)
    context.restoreGState()
}

private func forest(_ context: CGContext) {
    gradient(context, bottom: 0xDAE1C6, top: 0xB9D3CC)
    disc(context, x: 300, y: 1230, radius: 130, 0xFFF1CF)
    wave(context, from: CGPoint(x: 0, y: 760), control1: CGPoint(x: 400, y: 1140), control2: CGPoint(x: 800, y: 1130), to: CGPoint(x: 1200, y: 870), 0x8EAAA0)
    wave(context, from: CGPoint(x: 0, y: 710), control1: CGPoint(x: 500, y: 520), control2: CGPoint(x: 730, y: 1050), to: CGPoint(x: 1200, y: 730), 0x608C82)
    for (x, y, scale) in [(180.0, 740.0, 0.80), (500, 655, 0.90), (815, 770, 0.78), (1080, 625, 1.05)] {
        tree(context, x: x, y: y, scale: scale, 0x356D68)
    }
    wave(context, from: CGPoint(x: 0, y: 460), control1: CGPoint(x: 430, y: 800), control2: CGPoint(x: 890, y: 510), to: CGPoint(x: 1200, y: 610), 0x376C68)
    tree(context, x: 130, y: 285, scale: 1.5, 0x204F53)
    tree(context, x: 995, y: 220, scale: 1.65, 0x204F53)
    context.beginPath()
    context.move(to: CGPoint(x: 560, y: 620))
    context.addCurve(to: CGPoint(x: 410, y: 0), control1: CGPoint(x: 820, y: 430), control2: CGPoint(x: 260, y: 320))
    context.addLine(to: CGPoint(x: 805, y: 0))
    context.addCurve(to: CGPoint(x: 581, y: 620), control1: CGPoint(x: 330, y: 330), control2: CGPoint(x: 890, y: 405))
    context.closePath()
    context.setFillColor(color(0xDDBA94))
    context.fillPath()
    wave(context, from: CGPoint(x: 0, y: 130), control1: CGPoint(x: 130, y: 190), control2: CGPoint(x: 260, y: 220), to: CGPoint(x: 340, y: 0), 0x154E51)
}

private func mountains(_ context: CGContext) {
    gradient(context, bottom: 0xC3DFDA, top: 0x8DBCC4)
    disc(context, x: 900, y: 1230, radius: 145, 0xE9A38A)
    polygon(context, [(0, 440), (0, 830), (320, 1255), (690, 820), (960, 1160), (1200, 740), (1200, 440)], 0x507D89)
    polygon(context, [(196, 1090), (320, 1255), (465, 1085), (350, 1117), (295, 1070), (264, 1120)], 0xEDF0DC)
    polygon(context, [(860, 1015), (960, 1160), (1053, 998), (967, 1050), (935, 1020)], 0xD4E2D7)
    polygon(context, [(0, 310), (0, 570), (595, 1120), (1200, 430), (1200, 310)], 0x28596C)
    polygon(context, [(470, 1006), (595, 1120), (730, 966), (638, 1002), (604, 963), (560, 1020)], 0xF5E7CC)
    context.setFillColor(color(0x5BA4AA))
    context.fill(CGRect(x: 0, y: 0, width: 1200, height: 365))
    polygon(context, [(0, 365), (1200, 365), (595, 70)], 0x448594)
    wave(context, from: CGPoint(x: 0, y: 120), control1: CGPoint(x: 340, y: 260), control2: CGPoint(x: 760, y: 20), to: CGPoint(x: 1200, y: 160), 0x266B78)
    context.setStrokeColor(color(0xA1CDC5))
    context.setLineWidth(6)
    context.setLineCap(.round)
    for (x, y, length) in [(135.0, 278.0, 220.0), (760, 225, 170), (450, 130, 120)] {
        context.move(to: CGPoint(x: x, y: y))
        context.addLine(to: CGPoint(x: x + length, y: y))
        context.strokePath()
    }
}

for (name, draw) in [("harbor", harbor), ("forest", forest), ("mountains", mountains)] {
    guard let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
                                  bytesPerRow: width * 4, space: colorSpace,
                                  bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
        fatalError("Could not create the fixture canvas")
    }
    context.setShouldAntialias(true)
    draw(context)
    let url = output.appendingPathComponent(name + ".png")
    guard let image = context.makeImage(),
          let destination = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil) else {
        fatalError("Could not create \(url.lastPathComponent)")
    }
    CGImageDestinationAddImage(destination, image, nil)
    guard CGImageDestinationFinalize(destination) else { fatalError("Could not save \(url.lastPathComponent)") }
    print("Wrote \(url.lastPathComponent) · \(width) × \(height)")
}
