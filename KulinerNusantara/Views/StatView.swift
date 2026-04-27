import UIKit

final class StatView: UIView {

    private let iconLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 22)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let valueLabel = UILabel.make(
        font: DesignSystem.Font.callout(),
        alignment: .center
    )

    private let titleLabel = UILabel.make(
        font: DesignSystem.Font.caption(),
        color: DesignSystem.Color.textSecondary,
        alignment: .center
    )

    init(icon: String, value: String, title: String) {
        super.init(frame: .zero)
        iconLabel.text = icon
        valueLabel.text = value
        titleLabel.text = title
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func update(value: String) {
        valueLabel.text = value
    }

    private func setupUI() {
        translatesAutoresizingMaskIntoConstraints = false
        addSubviews(iconLabel, valueLabel, titleLabel)

        NSLayoutConstraint.activate([
            iconLabel.topAnchor.constraint(equalTo: topAnchor, constant: DesignSystem.Spacing.md),
            iconLabel.centerXAnchor.constraint(equalTo: centerXAnchor),

            valueLabel.topAnchor.constraint(equalTo: iconLabel.bottomAnchor, constant: DesignSystem.Spacing.xs),
            valueLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: DesignSystem.Spacing.xs),
            valueLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -DesignSystem.Spacing.xs),

            titleLabel.topAnchor.constraint(equalTo: valueLabel.bottomAnchor, constant: DesignSystem.Spacing.xs),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: DesignSystem.Spacing.xs),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -DesignSystem.Spacing.xs),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -DesignSystem.Spacing.md)
        ])
    }
}
