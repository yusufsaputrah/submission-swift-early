import UIKit

final class MainViewController: UIViewController {

    private var allFoods: [Food] = []
    private var filteredFoods: [Food] = []
    private var isSearching = false

    private var displayedFoods: [Food] { isSearching ? filteredFoods : allFoods }

    // MARK: - UI Components

    private let headerView: UIView = {
        let view = UIView()
        view.backgroundColor = DesignSystem.Color.primary
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let appTitleLabel = UILabel.make(
        text: "Kuliner Nusantara",
        font: DesignSystem.Font.largeTitle(),
        color: .white
    )

    private let appSubtitleLabel = UILabel.make(
        text: "Jelajahi kekayaan masakan Indonesia",
        font: DesignSystem.Font.subheadline(),
        color: UIColor.white.withAlphaComponent(0.8)
    )

    private let aboutButton: UIButton = {
        let config = UIImage.SymbolConfiguration(pointSize: 22, weight: .medium)
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "person.circle", withConfiguration: config), for: .normal)
        button.tintColor = .white
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let searchBar: UISearchBar = {
        let bar = UISearchBar()
        bar.placeholder = "Cari nama, asal daerah, atau kategori..."
        bar.searchBarStyle = .minimal
        bar.tintColor = DesignSystem.Color.primary
        bar.translatesAutoresizingMaskIntoConstraints = false
        return bar
    }()

    private let resultCountLabel = UILabel.make(
        font: DesignSystem.Font.subheadline(),
        color: DesignSystem.Color.textSecondary
    )

    private let tableView: UITableView = {
        let tv = UITableView(frame: .zero, style: .plain)
        tv.backgroundColor = .clear
        tv.separatorStyle = .none
        tv.showsVerticalScrollIndicator = false
        tv.contentInset = UIEdgeInsets(top: 4, left: 0, bottom: 20, right: 0)
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()

    private let loadingView = LoadingView()
    private let errorView = ErrorView()
    private let emptyView = EmptyView()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        loadData()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    // MARK: - Setup

    private func setupUI() {
        view.backgroundColor = DesignSystem.Color.background

        view.addSubviews(headerView, searchBar, resultCountLabel, tableView, loadingView, errorView, emptyView)
        headerView.addSubviews(appTitleLabel, appSubtitleLabel, aboutButton)

        aboutButton.addTarget(self, action: #selector(aboutButtonTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            aboutButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: DesignSystem.Spacing.md),
            aboutButton.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -DesignSystem.Spacing.xl),
            aboutButton.widthAnchor.constraint(equalToConstant: 36),
            aboutButton.heightAnchor.constraint(equalToConstant: 36),

            appTitleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: DesignSystem.Spacing.lg),
            appTitleLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            appTitleLabel.trailingAnchor.constraint(equalTo: aboutButton.leadingAnchor, constant: -DesignSystem.Spacing.sm),

            appSubtitleLabel.topAnchor.constraint(equalTo: appTitleLabel.bottomAnchor, constant: DesignSystem.Spacing.xs),
            appSubtitleLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: DesignSystem.Spacing.xl),
            appSubtitleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -DesignSystem.Spacing.xl),
            appSubtitleLabel.bottomAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -DesignSystem.Spacing.lg),

            searchBar.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: DesignSystem.Spacing.sm),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: DesignSystem.Spacing.sm),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -DesignSystem.Spacing.sm),

            resultCountLabel.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: DesignSystem.Spacing.xs),
            resultCountLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: DesignSystem.Spacing.xl),
            resultCountLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -DesignSystem.Spacing.xl),

            tableView.topAnchor.constraint(equalTo: resultCountLabel.bottomAnchor, constant: DesignSystem.Spacing.sm),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            loadingView.topAnchor.constraint(equalTo: searchBar.bottomAnchor),
            loadingView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loadingView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            errorView.topAnchor.constraint(equalTo: searchBar.bottomAnchor),
            errorView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            errorView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            errorView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            emptyView.topAnchor.constraint(equalTo: tableView.topAnchor),
            emptyView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptyView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            emptyView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        errorView.onRetry = { [weak self] in self?.loadData() }
    }

    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(FoodCell.self, forCellReuseIdentifier: FoodCell.reuseIdentifier)
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 100
        searchBar.delegate = self
    }

    // MARK: - Data Loading

    private func loadData() {
        errorView.hide()
        tableView.isHidden = true
        resultCountLabel.isHidden = true
        loadingView.startAnimating()

        FoodService.shared.loadFoods { [weak self] result in
            guard let self else { return }
            self.loadingView.stopAnimating()

            switch result {
            case .success(let foods):
                self.allFoods = foods
                self.tableView.isHidden = false
                self.resultCountLabel.isHidden = false
                self.updateResultCount()
                self.tableView.reloadData()

            case .failure(let error):
                self.errorView.show(message: error.localizedDescription ?? "Terjadi kesalahan tidak diketahui.")
            }
        }
    }

    private func updateResultCount() {
        let count = displayedFoods.count
        resultCountLabel.text = "\(count) makanan ditemukan"
    }

    private func updateEmptyState() {
        let isEmpty = isSearching && filteredFoods.isEmpty
        emptyView.isHidden = !isEmpty
        tableView.isHidden = isEmpty
    }

    // MARK: - Actions

    @objc private func aboutButtonTapped() {
        let aboutVC = AboutViewController()
        navigationController?.pushViewController(aboutVC, animated: true)
    }
}

// MARK: - UITableViewDataSource & Delegate

extension MainViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        displayedFoods.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: FoodCell.reuseIdentifier,
            for: indexPath
        ) as? FoodCell else {
            return UITableViewCell()
        }
        cell.configure(with: displayedFoods[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let food = displayedFoods[indexPath.row]
        let detailVC = DetailViewController(food: food)
        navigationController?.pushViewController(detailVC, animated: true)
    }
}

// MARK: - UISearchBarDelegate

extension MainViewController: UISearchBarDelegate {

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
            isSearching = false
        } else {
            isSearching = true
            let query = searchText.lowercased()
            filteredFoods = allFoods.filter {
                $0.name.lowercased().contains(query)
                || $0.origin.lowercased().contains(query)
                || $0.category.lowercased().contains(query)
            }
        }
        tableView.reloadData()
        updateResultCount()
        updateEmptyState()
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = nil
        searchBar.resignFirstResponder()
        isSearching = false
        filteredFoods = []
        tableView.reloadData()
        updateResultCount()
        updateEmptyState()
    }
}
