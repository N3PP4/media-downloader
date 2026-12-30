import AppKit
import Foundation

guard CommandLine.arguments.count == 4 else {
    fputs("usage: generate-icon.swift /path/to/AppIcon.iconset /path/to/tile.png /path/to/AppIcon.icns\n", stderr)
    exit(2)
}

let outputDirectory = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
try FileManager.default.createDirectory(at: outputDirectory, withIntermediateDirectories: true)

let outputs: [(Int, String)] = [
    (16, "icon_16x16.png"),
    (32, "icon_16x16@2x.png"),
    (32, "icon_32x32.png"),
    (64, "icon_32x32@2x.png"),
    (128, "icon_128x128.png"),
    (256, "icon_128x128@2x.png"),
    (256, "icon_256x256.png"),
    (512, "icon_256x256@2x.png"),
    (512, "icon_512x512.png"),
    (1024, "icon_512x512@2x.png")
]

let artwork = try Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[2]))
guard let tile = NSBitmapImageRep(data: artwork)?.cgImage else {
    throw NSError(domain: "IconGenerator", code: 3)
}

func drawIcon(size: Int) throws -> Data {
    guard let bitmap = NSBitmapImageRep(
        bitmapDataPlanes: nil,
        pixelsWide: size,
        pixelsHigh: size,
        bitsPerSample: 8,
        samplesPerPixel: 4,
        hasAlpha: true,
        isPlanar: false,
        colorSpaceName: .deviceRGB,
        bitmapFormat: [.alphaFirst],
        bytesPerRow: 0,
        bitsPerPixel: 0
    ), let graphicsContext = NSGraphicsContext(bitmapImageRep: bitmap) else {
        throw NSError(domain: "IconGenerator", code: 1)
    }

    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = graphicsContext
    let context = graphicsContext.cgContext
    let scale = CGFloat(size) / 1024
    context.scaleBy(x: scale, y: scale)
    context.setShouldAntialias(true)
    context.setAllowsAntialiasing(true)

    // Match the visual bounds of other Dock icons. Leave room for the shadow.
    let edge: CGFloat = size <= 32 ? 864 : 824
    let inset = (1024 - edge) / 2
    let rect = CGRect(x: inset, y: inset, width: edge, height: edge)
    let outline = CGPath(roundedRect: rect, cornerWidth: edge * 0.31,
                         cornerHeight: edge * 0.31, transform: nil)
    context.saveGState()
    context.setShadow(offset: CGSize(width: 0, height: -0.016 * CGFloat(size)),
                      blur: 0.024 * CGFloat(size), color: NSColor.black.withAlphaComponent(0.23).cgColor)
    context.setFillColor(NSColor.black.withAlphaComponent(0.75).cgColor)
    context.addPath(outline)
    context.fillPath()
    context.restoreGState()
    context.interpolationQuality = .high
    context.draw(tile, in: rect)
    NSGraphicsContext.restoreGraphicsState()

    guard let png = bitmap.representation(using: .png, properties: [:]) else {
        throw NSError(domain: "IconGenerator", code: 2)
    }
    return png
}

for (size, filename) in outputs {
    let data = try drawIcon(size: size)
    try data.write(to: outputDirectory.appendingPathComponent(filename), options: .atomic)
}

// Write the PNG-backed ICNS entries directly so headless builds work as well.
func entry(_ kind: String, _ payload: Data) -> Data {
    var length = UInt32(payload.count + 8).bigEndian
    return Data(kind.utf8) + withUnsafeBytes(of: &length) { Data($0) } + payload
}
let codes = ["icp4", "ic11", "icp5", "ic12", "ic07", "ic13", "ic08", "ic14", "ic09", "ic10"]
var icons = Data()
for (code, output) in zip(codes, outputs) {
    icons += entry(code, try Data(contentsOf: outputDirectory.appendingPathComponent(output.1)))
}
let iconURL = URL(fileURLWithPath: CommandLine.arguments[3])
try entry("icns", icons).write(to: iconURL, options: .atomic)
guard let check = NSImage(contentsOf: iconURL), check.isValid else {
    throw NSError(domain: "IconGenerator", code: 4)
}
