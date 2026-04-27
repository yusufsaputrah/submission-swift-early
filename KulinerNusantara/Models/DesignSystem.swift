import UIKit

enum DesignSystem {

    enum Color {
        static let primary = UIColor(red: 0.78, green: 0.27, blue: 0.09, alpha: 1.0)
        static let primaryDark = UIColor(red: 0.60, green: 0.18, blue: 0.04, alpha: 1.0)
        static let primaryLight = UIColor(red: 0.95, green: 0.88, blue: 0.82, alpha: 1.0)
        static let background = UIColor.systemGroupedBackground
        static let surface = UIColor.secondarySystemGroupedBackground
        static let textPrimary = UIColor.label
        static let textSecondary = UIColor.secondaryLabel
        static let textTertiary = UIColor.tertiaryLabel
        static let separator = UIColor.separator
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 20
        static let xxl: CGFloat = 24
        static let xxxl: CGFloat = 32
    }

    enum CornerRadius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 20
    }

    enum Font {
        static func largeTitle() -> UIFont { .systemFont(ofSize: 28, weight: .bold) }
        static func title1() -> UIFont { .systemFont(ofSize: 22, weight: .bold) }
        static func title2() -> UIFont { .systemFont(ofSize: 18, weight: .semibold) }
        static func headline() -> UIFont { .systemFont(ofSize: 16, weight: .semibold) }
        static func body() -> UIFont { .systemFont(ofSize: 15, weight: .regular) }
        static func callout() -> UIFont { .systemFont(ofSize: 14, weight: .medium) }
        static func subheadline() -> UIFont { .systemFont(ofSize: 13, weight: .regular) }
        static func caption() -> UIFont { .systemFont(ofSize: 11, weight: .medium) }
    }
}
