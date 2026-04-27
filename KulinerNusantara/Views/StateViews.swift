import UIKit

final class LoadingView: UIView {

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = DesignSystem.Color.primary
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()

    private let messageLabel = UILabel.make(
        text: "Memuat data...",
        font: DesignSystem.Font.body(),
        color: DesignSystem.Color.textSecondary,
        alignment: .center
    )

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func startAnimating() {
        activityIndicator.startAnimating()
        isHidden = false
    }

    func stopAnimating() {
        activityIndicator.stopAnimating()
        isHidden = true
    }

    private func setupUI() {
        backgroundColor = DesignSystem.Color.background
        translatesAutoresizingMaskIntoConstraints = false
        isHidden = true

        addSubviews(activityIndicator, messageLabel)

        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -20),

            messageLabel.topAnchor.constraint(equalTo: activityIndicator.bottomAnchor, constant: DesignSystem.Spacing.lg),
            messageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: DesignSystem.Spacing.xl),
            messageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -DesignSystem.Spacing.xl)
        ])
    }
}

final class ErrorView: UIView {

    var onRetry: (() -> Void)?

    private let iconLabel: UILabel = {
        let label = UILabel()
        label.text = "⚠️"
        label.font = .systemFont(ofSize: 48)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let titleLabel = UILabel.make(
        text: "Gagal Memuat Data",
        font: DesignSystem.Font.title2(),
        alignment: .center
    )

    private let messageLabel = UILabel.make(
        font: DesignSystem.Font.body(),
        color: DesignSystem.Color.textSecondary,
        lines: 0,
        alignment: .center
    )

    private let retryButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Coba Lagi", for: .normal)
        button.titleLabel?.font = DesignSystem.Font.headline()
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = DesignSystem.Color.primary
        button.layer.cornerRadius = DesignSystem.CornerRadius.md
        button.contentEdgeInsets = UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 24)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func show(message: String) {
        messageLabel.text = message
        isHidden = false
    }

    func hide() {
        isHidden = true
    }

    private func setupUI() {
        backgroundColor = DesignSystem.Color.background
        translatesAutoresizingMaskIntoConstraints = false
        isHidden = true

        addSubviews(iconLabel, titleLabel, messageLabel, retryButton)
        retryButton.addTarget(self, action: #selector(retryTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            iconLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconLabel.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -80),

            titleLabel.topAnchor.constraint(equalTo: iconLabel.bottomAnchor, constant: DesignSystem.Spacing.lg),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: DesignSystem.Spacing.xxl),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -DesignSystem.Spacing.xxl),

            messageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: DesignSystem.Spacing.sm),
            messageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: DesignSystem.Spacing.xxl),
            messageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -DesignSystem.Spacing.xxl),

            retryButton.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: DesignSystem.Spacing.xxl),
            retryButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            retryButton.heightAnchor.constraint(equalToConstant: 46)
        ])
    }

    @objc private func retryTapped() {
        onRetry?()
    }
}

final class EmptyView: UIView {

    private let iconLabel: UILabel = {
        let label = UILabel()
        label.text = "🔍"
        label.font = .systemFont(ofSize: 48)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let titleLabel = UILabel.make(
        text: "Makanan Tidak Ditemukan",
        font: DesignSystem.Font.title2(),
        alignment: .center
    )

    private let messageLabel = UILabel.make(
        text: "Coba kata kunci lain atau cari berdasarkan kategori.",
        font: DesignSystem.Font.body(),
        color: DesignSystem.Color.textSecondary,
        lines: 0,
        alignment: .center
    )

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        translatesAutoresizingMaskIntoConstraints = false
        isHidden = true

        addSubviews(iconLabel, titleLabel, messageLabel)

        NSLayoutConstraint.activate([
            iconLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconLabel.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -60),

            titleLabel.topAnchor.constraint(equalTo: iconLabel.bottomAnchor, constant: DesignSystem.Spacing.lg),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: DesignSystem.Spacing.xxl),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -DesignSystem.Spacing.xxl),

            messageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: DesignSystem.Spacing.sm),
            messageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: DesignSystem.Spacing.xxl),
            messageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -DesignSystem.Spacing.xxl)
        ])
    }
}
