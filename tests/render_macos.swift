// macOS / iOS engine: CoreText. Renders each test string with the font loaded from file and
// records glyph count and whether CoreText substituted another font (fallback) for any part.
// Usage: render_macos FONT.ttf strings.txt OUTDIR
import Foundation
import CoreText
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers

let a = CommandLine.arguments
let fontURL = URL(fileURLWithPath: a[1])
let strings = try! String(contentsOfFile: a[2], encoding: .utf8).components(separatedBy: "\n").dropLast()
let outDir = a[3]
try? FileManager.default.createDirectory(atPath: outDir, withIntermediateDirectories: true)
let descs = CTFontManagerCreateFontDescriptorsFromURL(fontURL as CFURL) as! [CTFontDescriptor]
let font = CTFontCreateWithFontDescriptor(descs[0], 120, nil)
let psName = CTFontCopyPostScriptName(font) as String
let W = 600, H = 480
var meta: [[String: Any]] = []
for (i, s) in strings.enumerated() {
    let ctx = CGContext(data: nil, width: W, height: H, bitsPerComponent: 8, bytesPerRow: 0,
                        space: CGColorSpaceCreateDeviceGray(), bitmapInfo: CGImageAlphaInfo.none.rawValue)!
    ctx.setFillColor(gray: 1, alpha: 1); ctx.fill(CGRect(x: 0, y: 0, width: W, height: H))
    let attrs: [NSAttributedString.Key: Any] = [NSAttributedString.Key(kCTFontAttributeName as String): font,
        NSAttributedString.Key(kCTForegroundColorAttributeName as String): CGColor(gray: 0, alpha: 1)]
    let line = CTLineCreateWithAttributedString(NSAttributedString(string: s, attributes: attrs))
    ctx.textPosition = CGPoint(x: 60, y: H - 330)
    CTLineDraw(line, ctx)
    var glyphs = 0; var fallback = false
    for run in CTLineGetGlyphRuns(line) as! [CTRun] {
        glyphs += CTRunGetGlyphCount(run)
        let rf = (CTRunGetAttributes(run) as NSDictionary)[kCTFontAttributeName as String] as! CTFont
        if (CTFontCopyPostScriptName(rf) as String) != psName { fallback = true }
    }
    let img = ctx.makeImage()!
    let url = URL(fileURLWithPath: "\(outDir)/\(String(format: "%04d", i)).png")
    let dest = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil)!
    CGImageDestinationAddImage(dest, img, nil); CGImageDestinationFinalize(dest)
    meta.append(["glyphs": glyphs, "notdef": false, "fallback": fallback])
}
let data = try! JSONSerialization.data(withJSONObject: meta)
try! data.write(to: URL(fileURLWithPath: "\(outDir)/meta.json"))
