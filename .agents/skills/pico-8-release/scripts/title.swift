// Render the chosen font without installing it. Run with swift title.swift FONT TITLE.
import Foundation
import CoreText

func fail(_ message: String) -> Never {
  FileHandle.standardError.write(Data((message + "\n").utf8))
  exit(1)
}

guard CommandLine.arguments.count == 3 else { fail("Expected a font file and title.") }
let url = URL(fileURLWithPath: CommandLine.arguments[1])
guard let data = try? Data(contentsOf: url),
      let descriptor = CTFontManagerCreateFontDescriptorFromData(data as CFData) else {
  fail("Cannot open \(url.lastPathComponent) with Core Text. Try a TTF or OTF.")
}

let em: CGFloat = 1000
let font = CTFontCreateWithFontDescriptor(descriptor, em, nil)
let fontKey = NSAttributedString.Key(kCTFontAttributeName as String)
let title = NSAttributedString(string: CommandLine.arguments[2], attributes: [fontKey: font])
let line = CTLineCreateWithAttributedString(title)
let outline = CGMutablePath()

// Use shaped runs so kerning and ligatures match the font's layout.
for run in CTLineGetGlyphRuns(line) as! [CTRun] {
  let attributes = CTRunGetAttributes(run) as NSDictionary
  let actual = attributes[kCTFontAttributeName] as! CTFont
  guard CTFontCopyPostScriptName(actual) as String == CTFontCopyPostScriptName(font) as String else {
    fail("The chosen font does not cover the whole title.")
  }
  let count = CTRunGetGlyphCount(run)
  var glyphs = [CGGlyph](repeating: 0, count: count)
  var positions = [CGPoint](repeating: .zero, count: count)
  let range = CFRange(location: 0, length: count)
  CTRunGetGlyphs(run, range, &glyphs)
  CTRunGetPositions(run, range, &positions)
  for (glyph, point) in zip(glyphs, positions) {
    guard glyph != 0 else { fail("Missing title glyph.") }
    if let path = CTFontCreatePathForGlyph(actual, glyph, nil) {
      outline.addPath(path, transform: CGAffineTransform(translationX: point.x, y: point.y))
    }
  }
}
guard !outline.isEmpty else { fail("The title has no visible outlines.") }

// Centre the original 1.1em line box, allowing for horizontal overhang.
let bounds = outline.boundingBoxOfPath
let width = CGFloat(CTLineGetTypographicBounds(line, nil, nil, nil))
let centre = (CTFontGetAscent(font) - CTFontGetDescent(font)) / 2
let halfWidth = ceil(max(width / 2, width / 2 - bounds.minX, bounds.maxX - width / 2))
let halfHeight = em * 0.55
var d = ""
outline.applyWithBlock { element in
  let points = element.pointee.points
  func point(_ i: Int) -> String {
    let x = points[i].x - width / 2 + halfWidth
    let y = centre + halfHeight - points[i].y
    return "\(Int(x.rounded())) \(Int(y.rounded()))"
  }
  switch element.pointee.type {
  case .moveToPoint: d += "M" + point(0)
  case .addLineToPoint: d += "L" + point(0)
  case .addQuadCurveToPoint: d += "Q" + point(0) + " " + point(1)
  case .addCurveToPoint: d += "C" + point(0) + " " + point(1) + " " + point(2)
  case .closeSubpath: d += "Z"
  @unknown default: fail("Unsupported glyph outline.")
  }
}
print("""
<svg aria-hidden="true" focusable="false" viewBox="0 0 \(Int(2*halfWidth)) \(Int(2*halfHeight))" style="width:\(2*halfWidth/em)em" fill="currentColor"><path d="\(d)"/></svg>
""")
