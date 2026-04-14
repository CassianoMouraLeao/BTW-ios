//
//  ProfileViewController.swift
//  BTW-ios
//

import UIKit

class ProfileViewController: UIViewController {

    // MARK: - Properties

    private let profileView = ProfileView()
    private let viewModel = ProfileViewModel()

    // MARK: - Lifecycle

    override func loadView() {
        view = profileView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profile"
        navigationController?.navigationBar.prefersLargeTitles = false
        setupTableView()
        setupHeader()
        bindViewModel()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        resizeTableHeaderView()
    }

    // MARK: - Setup

    private func setupTableView() {
        profileView.tableView.delegate = self
        profileView.tableView.dataSource = self
        profileView.tableView.register(UITableViewCell.self, forCellReuseIdentifier: "MenuCell")
    }

    private func setupHeader() {
        let header = ProfileHeaderView()
        header.editProfileButton.addTarget(self, action: #selector(editProfileTapped), for: .touchUpInside)
        
        // Configure header with view model data
        header.configure(
            name: viewModel.userName,
            username: viewModel.userHandle,
            bio: viewModel.userBio,
            initials: viewModel.userInitials,
            postsCount: viewModel.postsCount,
            followersCount: viewModel.followersCount,
            followingCount: viewModel.followingCount
        )
        
        // Get the proper width first
        let width = view.bounds.width > 0 ? view.bounds.width : UIScreen.main.bounds.width
        
        // Calculate the size needed for the header
        let targetSize = CGSize(
            width: width,
            height: UIView.layoutFittingCompressedSize.height
        )
        let size = header.systemLayoutSizeFitting(
            targetSize,
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
        
        // Set frame with proper dimensions before adding to table
        header.frame = CGRect(x: 0, y: 0, width: width, height: size.height)
        profileView.tableView.tableHeaderView = header
    }

    private func resizeTableHeaderView() {
        guard let header = profileView.tableView.tableHeaderView else { return }
        
        // Ensure we have a valid width to work with
        let width = profileView.tableView.bounds.width
        guard width > 0 else { return }
        
        let targetSize = CGSize(
            width: width,
            height: UIView.layoutFittingCompressedSize.height
        )
        let size = header.systemLayoutSizeFitting(
            targetSize,
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
        guard header.frame.height != size.height else { return }
        header.frame.size = CGSize(width: width, height: size.height)
        profileView.tableView.tableHeaderView = header
    }
    
    private func bindViewModel() {
        viewModel.onEditProfileRequested = { [weak self] in
            self?.editProfileTapped()
        }
        
        viewModel.onSettingsRequested = { [weak self] in
            self?.navigateToSettings()
        }
        
        viewModel.onLogoutRequested = { [weak self] in
            self?.showLogoutAlert()
        }
    }

    // MARK: - Actions

    @objc private func editProfileTapped() {
        let editProfileViewController = EditProfileViewController()
        navigationController?.pushViewController(editProfileViewController, animated: true)
    }
    
    private func navigateToSettings() {
        navigationController?.pushViewController(SettingsViewController(), animated: true)
    }

    private func showLogoutAlert() {
        let alert = UIAlertController(
            title: "Log Out",
            message: "Are you sure you want to log out?",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Log Out", style: .destructive))
        present(alert, animated: true)
    }
}

// MARK: - UITableViewDataSource & Delegate

extension ProfileViewController: UITableViewDataSource, UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        viewModel.numberOfSections
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfItems(in: section)
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        viewModel.sectionTitle(for: section)
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MenuCell", for: indexPath)
        let item = viewModel.menuItem(at: indexPath)

        var config = cell.defaultContentConfiguration()
        config.text = item.title
        config.image = UIImage(systemName: item.systemIcon)
        config.imageProperties.tintColor = item.tintColor

        if viewModel.isLogoutItem(at: indexPath) {
            config.textProperties.color = .systemRed
            cell.accessoryType = .none
        } else {
            cell.accessoryType = .disclosureIndicator
        }

        cell.contentConfiguration = config
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        viewModel.handleMenuSelection(at: indexPath)
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        54
    }
}
