import UIKit

final class SectionHeaderView: UIView {

    private let accentBar: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.primary
        view.layer.cornerRadius = 2
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let titleLabel: UILabel

    init(title: String) {
        titleLabel = UILabel.make(text: title, font: DesignSystem.Font.title2())
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        addSubviews(accentBar, titleLabel)

        NSLayoutConstraint.activate([
            accentBar.leadingAnchor.constraint(equalTo: leadingAnchor),
            accentBar.topAnchor.constraint(equalTo: topAnchor, constant: 2),
            accentBar.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -2),
            accentBar.widthAnchor.constraint(equalToConstant: 4),

            titleLabel.leadingAnchor.constraint(equalTo: accentBar.trailingAnchor, constant: DesignSystem.Spacing.sm),
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}
