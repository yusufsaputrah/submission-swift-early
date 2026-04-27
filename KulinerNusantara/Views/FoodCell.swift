import UIKit

final class FoodCell: UITableViewCell {

    static let reuseIdentifier = "FoodCell"

    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.surface
        view.layer.cornerRadius = DesignSystem.CornerRadius.lg
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let foodImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = DesignSystem.CornerRadius.md
        imageView.backgroundColor = DesignSystem.Color.primaryLight
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let nameLabel = UILabel.make(font: DesignSystem.Font.headline())

    private let originLabel = UILabel.make(
        font: DesignSystem.Font.subheadline(),
        color: DesignSystem.Color.textSecondary
    )

    private let categoryBadge: UILabel = {
        let label = UILabel()
        label.font = DesignSystem.Font.caption()
        label.textColor = DesignSystem.Color.primary
        label.backgroundColor = DesignSystem.Color.primaryLight
        label.layer.cornerRadius = DesignSystem.CornerRadius.sm
        label.clipsToBounds = true
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let caloriesLabel = UILabel.make(
        font: DesignSystem.Font.subheadline(),
        color: DesignSystem.Color.textSecondary
    )

    private let chevronImageView: UIImageView = {
        let config = UIImage.SymbolConfiguration(pointSize: 12, weight: .medium)
        let imageView = UIImageView(image: UIImage(systemName: "chevron.right", withConfiguration: config))
        imageView.tintColor = DesignSystem.Color.textTertiary
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        UIView.animate(withDuration: 0.15) {
            self.containerView.alpha = highlighted ? 0.7 : 1.0
            self.containerView.transform = highlighted ? CGAffineTransform(scaleX: 0.98, y: 0.98) : .identity
        }
    }

    private func setupUI() {
        backgroundColor = .clear
        selectionStyle = .none

        contentView.addSubview(containerView)
        containerView.addSubviews(foodImageView, nameLabel, originLabel, categoryBadge, caloriesLabel, chevronImageView)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: DesignSystem.Spacing.sm),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.lg),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.lg),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -DesignSystem.Spacing.sm),

            foodImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: DesignSystem.Spacing.md),
            foodImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            foodImageView.widthAnchor.constraint(equalToConstant: 68),
            foodImageView.heightAnchor.constraint(equalToConstant: 68),

            nameLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: DesignSystem.Spacing.lg),
            nameLabel.leadingAnchor.constraint(equalTo: foodImageView.trailingAnchor, constant: DesignSystem.Spacing.md),
            nameLabel.trailingAnchor.constraint(equalTo: chevronImageView.leadingAnchor, constant: -DesignSystem.Spacing.sm),

            originLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: DesignSystem.Spacing.xs),
            originLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            originLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),

            categoryBadge.topAnchor.constraint(equalTo: originLabel.bottomAnchor, constant: DesignSystem.Spacing.sm),
            categoryBadge.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            categoryBadge.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -DesignSystem.Spacing.lg),
            categoryBadge.heightAnchor.constraint(equalToConstant: 22),

            caloriesLabel.centerYAnchor.constraint(equalTo: categoryBadge.centerYAnchor),
            caloriesLabel.leadingAnchor.constraint(equalTo: categoryBadge.trailingAnchor, constant: DesignSystem.Spacing.sm),

            chevronImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            chevronImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -DesignSystem.Spacing.lg),
            chevronImageView.widthAnchor.constraint(equalToConstant: 12),
            chevronImageView.heightAnchor.constraint(equalToConstant: 18)
        ])
    }

    func configure(with food: Food) {
        foodImageView.image = UIImage(named: food.images)
        nameLabel.text = food.name
        originLabel.text = "📍 \(food.origin)"
        categoryBadge.text = "  \(food.category)  "
        caloriesLabel.text = "🔥 \(food.calories) kcal"
    }
}
