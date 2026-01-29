import Foundation

/// Minimal display width estimator for terminal rendering.
/// Approximates East Asian wide characters and common emoji as width 2.
public struct DisplayWidth {
    public init() {}

    public func callAsFunction(_ string: String) -> Int {
        var width = 0
        for scalar in string.unicodeScalars {
            if scalar.properties.isWhitespace {
                width += 1
                continue
            }

            let value = scalar.value
            if DisplayWidth.isWideScalar(value) {
                width += 2
            } else if scalar.properties.isEmojiPresentation || scalar.properties.isEmoji {
                width += 2
            } else {
                width += 1
            }
        }
        return width
    }

    private static func isWideScalar(_ value: UInt32) -> Bool {
        switch value {
        case 0x1100...0x115F:
            return true
        case 0x2329, 0x232A:
            return true
        case 0x2E80...0xA4CF:
            return true
        case 0xAC00...0xD7A3:
            return true
        case 0xF900...0xFAFF:
            return true
        case 0xFE10...0xFE19:
            return true
        case 0xFE30...0xFE6F:
            return true
        case 0xFF00...0xFF60:
            return true
        case 0xFFE0...0xFFE6:
            return true
        case 0x1F300...0x1F64F:
            return true
        case 0x1F900...0x1F9FF:
            return true
        case 0x20000...0x2FFFD:
            return true
        case 0x30000...0x3FFFD:
            return true
        default:
            return false
        }
    }
}
