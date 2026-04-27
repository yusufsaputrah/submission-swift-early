import UIKit

final class DetailViewController: UIViewController {

    private let food: Food
    private var isFavorite = false

    // MARK: - UI Components

    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsVerticalScrollIndicator = false
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let heroView: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.primary
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let heroImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let nameLabel = UILabel.make(
        font: DesignSystem.Font.largeTitle(),
        lines: 0
    )

    private let originLabel = UILabel.make(
        font: DesignSystem.Font.callout(),
        color: DesignSystem.Color.primary
    )

    private let statsCard: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.surface
        view.layer.cornerRadius = DesignSystem.CornerRadius.lg
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let statsStackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .horizontal
        sv.distribution = .fillEqually
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let calorieStat = StatView(icon: "🔥", value: "", title: "Kalori")
    private let categoryStat = StatView(icon: "🏷️", value: "", title: "Kategori")
    private let difficultyStat = StatView(icon: "⭐", value: "", title: "Kesulitan")
    private let timeStat = StatView(icon: "⏱️", value: "", title: "Waktu")

    private let descriptionHeader = SectionHeaderView(title: "Deskripsi")

    private let descriptionLabel = UILabel.make(
        font: DesignSystem.Font.body(),
        color: DesignSystem.Color.textSecondary,
        lines: 0
    )

    private let ingredientsHeader = SectionHeaderView(title: "Bahan-Bahan")

    private let ingredientsStackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.spacing = DesignSystem.Spacing.sm
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private lazy var favoriteButton: UIButton = {
        let button = UIButton(type: .system)
        button.titleLabel?.font = DesignSystem.Font.headline()
        button.setTitleColor(DesignSystem.Color.primary, for: .normal)
        button.layer.cornerRadius = DesignSystem.CornerRadius.md
        button.layer.borderWidth = 1.5
        button.layer.borderColor = DesignSystem.Color.primary.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(favoriteTapped), for: .touchUpInside)
        return button
    }()

    private lazy var shareButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Bagikan Resep  ↗", for: .normal)
        button.titleLabel?.font = DesignSystem.Font.headline()
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = DesignSystem.Color.primary
        button.layer.cornerRadius = DesignSystem.CornerRadius.md
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(shareTapped), for: .touchUpInside)
        return button
    }()

    private let buttonRowStack: UIStackView = {
        let sv = UIStackView()
        sv.axis = .horizontal
        sv.spacing = DesignSystem.Spacing.md
        sv.distribution = .fillEqually
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    // MARK: - Init

    init(food: Food) {
        self.food = food
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigation()
        setupUI()
        configureContent()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    // MARK: - Setup

    private func setupNavigation() {
        title = food.name
        navigationController?.navigationBar.tintColor = DesignSystem.Color.primary

        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = DesignSystem.Color.background
        appearance.titleTextAttributes = [.foregroundColor: DesignSystem.Color.textPrimary]
        navigationItem.standardAppearance = appearance
        navigationItem.scrollEdgeAppearance = appearance
    }

    private func setupUI() {
        view.backgroundColor = DesignSystem.Color.background

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        statsCard.addSubview(statsStackView)
        [calorieStat, categoryStat, difficultyStat, timeStat].forEach {
            statsStackView.addArrangedSubview($0)
        }

        addStatDividers()

        buttonRowStack.addArrangedSubview(favoriteButton)
        buttonRowStack.addArrangedSubview(shareButton)

        contentView.addSubviews(
            heroView,
            nameLabel,
            originLabel,
            statsCard,
            descriptionHeader,
            descriptionLabel,
            ingredientsHeader,
            ingredientsStackView,
            buttonRowStack
        )
        heroView.addSubview(heroImageView)

        setupConstraints()
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            heroView.topAnchor.constraint(equalTo: contentView.topAnchor),
            heroView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            heroView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            heroView.heightAnchor.constraint(equalToConstant: 200),

            heroImageView.topAnchor.constraint(equalTo: heroView.topAnchor),
            heroImageView.leadingAnchor.constraint(equalTo: heroView.leadingAnchor),
            heroImageView.trailingAnchor.constraint(equalTo: heroView.trailingAnchor),
            heroImageView.bottomAnchor.constraint(equalTo: heroView.bottomAnchor),

            nameLabel.topAnchor.constraint(equalTo: heroView.bottomAnchor, constant: DesignSystem.Spacing.xl),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            originLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: DesignSystem.Spacing.xs),
            originLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            originLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            statsCard.topAnchor.constraint(equalTo: originLabel.bottomAnchor, constant: DesignSystem.Spacing.xl),
            statsCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.lg),
            statsCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.lg),

            statsStackView.topAnchor.constraint(equalTo: statsCard.topAnchor, constant: DesignSystem.Spacing.sm),
            statsStackView.leadingAnchor.constraint(equalTo: statsCard.leadingAnchor, constant: DesignSystem.Spacing.sm),
            statsStackView.trailingAnchor.constraint(equalTo: statsCard.trailingAnchor, constant: -DesignSystem.Spacing.sm),
            statsStackView.bottomAnchor.constraint(equalTo: statsCard.bottomAnchor, constant: -DesignSystem.Spacing.sm),

            descriptionHeader.topAnchor.constraint(equalTo: statsCard.bottomAnchor, constant: DesignSystem.Spacing.xxl),
            descriptionHeader.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            descriptionHeader.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            descriptionLabel.topAnchor.constraint(equalTo: descriptionHeader.bottomAnchor, constant: DesignSystem.Spacing.md),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            ingredientsHeader.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: DesignSystem.Spacing.xxl),
            ingredientsHeader.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            ingredientsHeader.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            ingredientsStackView.topAnchor.constraint(equalTo: ingredientsHeader.bottomAnchor, constant: DesignSystem.Spacing.md),
            ingredientsStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            ingredientsStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            buttonRowStack.topAnchor.constraint(equalTo: ingredientsStackView.bottomAnchor, constant: DesignSystem.Spacing.xxxl),
            buttonRowStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            buttonRowStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),
            buttonRowStack.heightAnchor.constraint(equalToConstant: 50),
            buttonRowStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -DesignSystem.Spacing.xxxl)
        ])
    }

    private func addStatDividers() {
        for i in 0..<3 {
            let divider = UIView()
            divider.backgroundColor = DesignSystem.Color.separator
            divider.translatesAutoresizingMaskIntoConstraints = false
            statsCard.addSubview(divider)
            let stat = statsStackView.arrangedSubviews[i]
            NSLayoutConstraint.activate([
                divider.topAnchor.constraint(equalTo: statsCard.topAnchor, constant: DesignSystem.Spacing.lg),
                divider.bottomAnchor.constraint(equalTo: statsCard.bottomAnchor, constant: -DesignSystem.Spacing.lg),
                divider.widthAnchor.constraint(equalToConstant: 0.5),
                divider.trailingAnchor.constraint(equalTo: stat.trailingAnchor)
            ])
        }
    }

    // MARK: - Content Configuration

    private func configureContent() {
        heroImageView.image = UIImage(named: food.images)
        nameLabel.text = food.name
        originLabel.text = "📍 \(food.origin)"
        descriptionLabel.text = food.description

        calorieStat.update(value: "\(food.calories)\nkkal")
        categoryStat.update(value: food.category)
        difficultyStat.update(value: food.difficulty)
        timeStat.update(value: food.servingTime)

        food.ingredients.forEach { ingredient in
            ingredientsStackView.addArrangedSubview(makeIngredientRow(ingredient))
        }

        updateFavoriteButton()
    }

    private func makeIngredientRow(_ ingredient: String) -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false

        let dot = UIView()
        dot.backgroundColor = DesignSystem.Color.primary
        dot.layer.cornerRadius = 4
        dot.translatesAutoresizingMaskIntoConstraints = false

        let label = UILabel.make(
            text: ingredient,
            font: DesignSystem.Font.body(),
            color: DesignSystem.Color.textSecondary
        )

        container.addSubviews(dot, label)

        NSLayoutConstraint.activate([
            dot.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            dot.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            dot.widthAnchor.constraint(equalToConstant: 8),
            dot.heightAnchor.constraint(equalToConstant: 8),

            label.leadingAnchor.constraint(equalTo: dot.trailingAnchor, constant: DesignSystem.Spacing.md),
            label.topAnchor.constraint(equalTo: container.topAnchor, constant: DesignSystem.Spacing.xs),
            label.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            label.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -DesignSystem.Spacing.xs)
        ])

        return container
    }

    private func updateFavoriteButton() {
        let title = isFavorite ? "  Tersimpan  ♥" : "  Simpan  ♡"
        favoriteButton.setTitle(title, for: .normal)
        favoriteButton.setTitleColor(isFavorite ? .white : DesignSystem.Color.primary, for: .normal)
        favoriteButton.backgroundColor = isFavorite ? DesignSystem.Color.primary : .clear
    }

    // MARK: - Actions

    @objc private func favoriteTapped() {
        isFavorite.toggle()
        UIView.transition(with: favoriteButton, duration: 0.2, options: .transitionCrossDissolve) {
            self.updateFavoriteButton()
        }
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
    }

    @objc private func shareTapped() {
        let message = """
        🍽️ \(food.name)
        📍 Asal: \(food.origin)
        🔥 \(food.calories) kcal | ⏱️ \(food.servingTime)
        
        \(food.description)
        
        Temukan resep lengkap di Kuliner Nusantara!
        """
        let activityVC = UIActivityViewController(activityItems: [message], applicationActivities: nil)
        present(activityVC, animated: true)
    }
}
