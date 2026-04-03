import SwiftUI

enum EGTheme {
    static let background = Color(hex: "060E20")
    static let surface = Color(hex: "0F1930")
    static let surfaceHigh = Color(hex: "192540")
    static let primary = Color(hex: "A3A6FF")
    static let primaryDeep = Color(hex: "6063EE")
    static let secondary = Color(hex: "FF67AD")
    static let warning = Color(hex: "FFB148")
    static let success = Color(hex: "5CE1A8")
    static let danger = Color(hex: "FF6E84")
    static let textPrimary = Color(hex: "DEE5FF")
    static let textMuted = Color(hex: "A3AAC4")
}

enum EGSpacing {
    static let xxs: CGFloat = 4
    static let xs: CGFloat = 8
    static let sm: CGFloat = 12
    static let md: CGFloat = 16
    static let lg: CGFloat = 20
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
}

enum EGRadius {
    static let sm: CGFloat = 10
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 6:
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}
