import UIKit

final class AboutViewController: UIViewController {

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

    private let headerView: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.primary
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let avatarContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.primaryLight
        view.layer.cornerRadius = 56
        view.layer.borderWidth = 4
        view.layer.borderColor = UIColor.white.cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // --- PERUBAHAN: Mengganti avatarLabel menjadi avatarImageView ---
    private let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "yusuf.png") // Memanggil file gambar
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 56 // Disamakan dengan container agar bulat sempurna
        imageView.clipsToBounds = true // Memotong gambar yang keluar dari corner radius
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    // ---------------------------------------------------------------

    private let nameLabel = UILabel.make(
        text: "Yusuf Saputrah",
        font: DesignSystem.Font.title1(),
        alignment: .center
    )

    private let roleLabel = UILabel.make(
        text: "iOS Developer",
        font: DesignSystem.Font.callout(),
        color: DesignSystem.Color.primary,
        alignment: .center
    )

    private let bioCard: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.surface
        view.layer.cornerRadius = DesignSystem.CornerRadius.lg
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let bioTitleLabel = UILabel.make(
        text: "📝  Tentang Saya",
        font: DesignSystem.Font.headline()
    )

    private let bioContentLabel = UILabel.make(
        text: "Seorang mahasiswa IT yang bersemangat dalam pengembangan aplikasi iOS. Memiliki ketertarikan mendalam terhadap kuliner Nusantara dan ingin memperkenalkan kekayaan masakan Indonesia kepada dunia melalui teknologi.",
        font: DesignSystem.Font.body(),
        color: DesignSystem.Color.textSecondary,
        lines: 0
    )

    private let infoStackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.spacing = DesignSystem.Spacing.sm
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let appCard: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.surface
        view.layer.cornerRadius = DesignSystem.CornerRadius.lg
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let appTitleLabel = UILabel.make(
        text: "🍽️  Tentang Aplikasi",
        font: DesignSystem.Font.headline()
    )

    private let appContentLabel = UILabel.make(
        text: "Kuliner Nusantara menampilkan informasi lengkap tentang masakan tradisional Indonesia dari berbagai daerah. Dari Sabang sampai Merauke, setiap daerah memiliki kekayaan kuliner yang unik dan lezat.",
        font: DesignSystem.Font.body(),
        color: DesignSystem.Color.textSecondary,
        lines: 0
    )

    private let versionLabel = UILabel.make(
        text: "Versi 1.0.0",
        font: DesignSystem.Font.caption(),
        color: DesignSystem.Color.textTertiary,
        alignment: .center
    )

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigation()
        setupUI()
        buildInfoRows()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    // MARK: - Setup

    private func setupNavigation() {
        title = "About"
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

        contentView.addSubviews(
            headerView,
            avatarContainerView,
            nameLabel,
            roleLabel,
            bioCard,
            infoStackView,
            appCard,
            versionLabel
        )
        
        // --- PERUBAHAN: Memasukkan avatarImageView ke dalam container ---
        avatarContainerView.addSubview(avatarImageView)
        // ----------------------------------------------------------------
        
        bioCard.addSubviews(bioTitleLabel, bioContentLabel)
        appCard.addSubviews(appTitleLabel, appContentLabel)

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

            headerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 100),

            avatarContainerView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            avatarContainerView.centerYAnchor.constraint(equalTo: headerView.bottomAnchor),
            avatarContainerView.widthAnchor.constraint(equalToConstant: 112),
            avatarContainerView.heightAnchor.constraint(equalToConstant: 112),

            // --- PERUBAHAN: Membuat gambar mengisi penuh container ---
            avatarImageView.topAnchor.constraint(equalTo: avatarContainerView.topAnchor),
            avatarImageView.leadingAnchor.constraint(equalTo: avatarContainerView.leadingAnchor),
            avatarImageView.trailingAnchor.constraint(equalTo: avatarContainerView.trailingAnchor),
            avatarImageView.bottomAnchor.constraint(equalTo: avatarContainerView.bottomAnchor),
            // ---------------------------------------------------------

            nameLabel.topAnchor.constraint(equalTo: avatarContainerView.bottomAnchor, constant: DesignSystem.Spacing.lg),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            roleLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: DesignSystem.Spacing.xs),
            roleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            roleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            bioCard.topAnchor.constraint(equalTo: roleLabel.bottomAnchor, constant: DesignSystem.Spacing.xl),
            bioCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.lg),
            bioCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.lg),

            bioTitleLabel.topAnchor.constraint(equalTo: bioCard.topAnchor, constant: DesignSystem.Spacing.lg),
            bioTitleLabel.leadingAnchor.constraint(equalTo: bioCard.leadingAnchor, constant: DesignSystem.Spacing.lg),
            bioTitleLabel.trailingAnchor.constraint(equalTo: bioCard.trailingAnchor, constant: -DesignSystem.Spacing.lg),

            bioContentLabel.topAnchor.constraint(equalTo: bioTitleLabel.bottomAnchor, constant: DesignSystem.Spacing.sm),
            bioContentLabel.leadingAnchor.constraint(equalTo: bioCard.leadingAnchor, constant: DesignSystem.Spacing.lg),
            bioContentLabel.trailingAnchor.constraint(equalTo: bioCard.trailingAnchor, constant: -DesignSystem.Spacing.lg),
            bioContentLabel.bottomAnchor.constraint(equalTo: bioCard.bottomAnchor, constant: -DesignSystem.Spacing.lg),

            infoStackView.topAnchor.constraint(equalTo: bioCard.bottomAnchor, constant: DesignSystem.Spacing.md),
            infoStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.lg),
            infoStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.lg),

            appCard.topAnchor.constraint(equalTo: infoStackView.bottomAnchor, constant: DesignSystem.Spacing.md),
            appCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: DesignSystem.Spacing.lg),
            appCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -DesignSystem.Spacing.lg),

            appTitleLabel.topAnchor.constraint(equalTo: appCard.topAnchor, constant: DesignSystem.Spacing.lg),
            appTitleLabel.leadingAnchor.constraint(equalTo: appCard.leadingAnchor, constant: DesignSystem.Spacing.lg),
            appTitleLabel.trailingAnchor.constraint(equalTo: appCard.trailingAnchor, constant: -DesignSystem.Spacing.lg),

            appContentLabel.topAnchor.constraint(equalTo: appTitleLabel.bottomAnchor, constant: DesignSystem.Spacing.sm),
            appContentLabel.leadingAnchor.constraint(equalTo: appCard.leadingAnchor, constant: DesignSystem.Spacing.lg),
            appContentLabel.trailingAnchor.constraint(equalTo: appCard.trailingAnchor, constant: -DesignSystem.Spacing.lg),
            appContentLabel.bottomAnchor.constraint(equalTo: appCard.bottomAnchor, constant: -DesignSystem.Spacing.lg),

            versionLabel.topAnchor.constraint(equalTo: appCard.bottomAnchor, constant: DesignSystem.Spacing.xl),
            versionLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            versionLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -DesignSystem.Spacing.xxxl)
        ])
    }

    // MARK: - Info Rows

    private func buildInfoRows() {
        let rows: [(String, String, String)] = [
            ("🎓", "Universitas", "Institut Teknologi Sepuluh Nopember"),
            ("📧", "Email", "yusuf@email.com"),
            ("📱", "No. HP", "+62 12345678"),
            ("🏙️", "Kota", "Surabaya, Jawa Timur"),
            ("💼", "Angkatan", "2023")
        ]
        rows.forEach { infoStackView.addArrangedSubview(makeInfoRow($0.0, $0.1, $0.2)) }
    }

    private func makeInfoRow(_ icon: String, _ labelText: String, _ valueText: String) -> UIView {
        let container = UIView()
        container.backgroundColor = DesignSystem.Color.surface
        container.layer.cornerRadius = DesignSystem.CornerRadius.md
        container.translatesAutoresizingMaskIntoConstraints = false

        let iconLabel: UILabel = {
            let l = UILabel()
            l.text = icon
            l.font = .systemFont(ofSize: 20)
            l.translatesAutoresizingMaskIntoConstraints = false
            return l
        }()

        let nameLabel = UILabel.make(
            text: labelText,
            font: DesignSystem.Font.caption(),
            color: DesignSystem.Color.textSecondary
        )

        let valueLabel = UILabel.make(
            text: valueText,
            font: DesignSystem.Font.callout()
        )

        container.addSubviews(iconLabel, nameLabel, valueLabel)

        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 56),

            iconLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: DesignSystem.Spacing.lg),
            iconLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            iconLabel.widthAnchor.constraint(equalToConstant: 28),

            nameLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: DesignSystem.Spacing.md),
            nameLabel.leadingAnchor.constraint(equalTo: iconLabel.trailingAnchor, constant: DesignSystem.Spacing.md),
            nameLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -DesignSystem.Spacing.lg),

            valueLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: DesignSystem.Spacing.xs),
            valueLabel.leadingAnchor.constraint(equalTo: iconLabel.trailingAnchor, constant: DesignSystem.Spacing.md),
            valueLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -DesignSystem.Spacing.lg),
            valueLabel.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -DesignSystem.Spacing.md)
        ])

        return container
    }
}
