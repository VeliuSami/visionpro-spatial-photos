import CoreGraphics
import ImageIO
import UIKit

enum PhotoTextureFactory {
    static func makeCGImage(for photo: PhotoItem, size: CGSize = CGSize(width: 1024, height: 768)) -> CGImage? {
        let uiColor = UIColor(photo.accent)
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        uiColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha)

        let width = Int(size.width)
        let height = Int(size.height)
        let bytesPerRow = width * 4
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        guard let context = CGContext(
            data: nil,
            width: width,
            height: height,
            bitsPerComponent: 8,
            bytesPerRow: bytesPerRow,
            space: colorSpace,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else {
            return nil
        }

        let top = UIColor(red: red, green: green, blue: blue, alpha: 1)
        let bottom = UIColor(red: red * 0.35, green: green * 0.35, blue: blue * 0.35, alpha: 1)
        let colors = [top.cgColor, bottom.cgColor] as CFArray
        let locations: [CGFloat] = [0, 1]
        guard let gradient = CGGradient(
            colorsSpace: colorSpace,
            colors: colors,
            locations: locations
        ) else {
            return nil
        }

        context.drawLinearGradient(
            gradient,
            start: CGPoint(x: 0, y: height),
            end: CGPoint(x: width, y: 0),
            options: []
        )

        let title = photo.title as NSString
        let attrs: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 56, weight: .semibold),
            .foregroundColor: UIColor.white.withAlphaComponent(0.92)
        ]
        let textSize = title.size(withAttributes: attrs)
        let textRect = CGRect(
            x: (CGFloat(width) - textSize.width) / 2,
            y: CGFloat(height) * 0.42 - textSize.height / 2,
            width: textSize.width,
            height: textSize.height
        )
        context.saveGState()
        context.translateBy(x: 0, y: CGFloat(height))
        context.scaleBy(x: 1, y: -1)
        UIGraphicsPushContext(context)
        title.draw(in: textRect, withAttributes: attrs)
        UIGraphicsPopContext()
        context.restoreGState()

        return context.makeImage()
    }

    static func writeTemporaryJPEG(_ image: CGImage) -> URL? {
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("spatial-sample-\(UUID().uuidString).jpg")
        guard let destination = CGImageDestinationCreateWithURL(url as CFURL, "public.jpeg" as CFString, 1, nil) else {
            return nil
        }
        CGImageDestinationAddImage(destination, image, nil)
        guard CGImageDestinationFinalize(destination) else { return nil }
        return url
    }
}
