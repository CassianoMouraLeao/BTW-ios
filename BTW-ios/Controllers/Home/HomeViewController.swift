//
//  HomeViewController.swift
//  BTW-ios
//

import UIKit

class HomeViewController: UIViewController {

    // MARK: - Properties

    private let homeView = HomeView()
    private let viewModel = HomeViewModel()

    // MARK: - Lifecycle

    override func loadView() {
        view = homeView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Portfolio"
        navigationController?.navigationBar.prefersLargeTitles = true
        setupTableView()
        setupTableHeader()
        bindViewModel()
        viewModel.fetchAppData()
    }

    // MARK: - Setup

    private func setupTableView() {
        homeView.tableView.delegate = self
        homeView.tableView.dataSource = self
        homeView.tableView.register(AppCardCell.self, forCellReuseIdentifier: AppCardCell.reuseIdentifier)
    }

    private func setupTableHeader() {
        let header = PortfolioHeaderView()
        let width = view.bounds.width > 0 ? view.bounds.width : UIScreen.main.bounds.width
        header.frame = CGRect(x: 0, y: 0, width: width, height: 90)
        homeView.tableView.tableHeaderView = header
    }
    
    private func bindViewModel() {
        // Called when app data is updated
        viewModel.onAppDataUpdated = { [weak self] index in
            guard let self else { return }
            
            let indexPath = IndexPath(row: index, section: 0)
            // Only reload if the cell is currently visible to avoid jarring reloads
            if self.homeView.tableView.indexPathsForVisibleRows?.contains(indexPath) == true {
                if let cell = self.homeView.tableView.cellForRow(at: indexPath) as? AppCardCell {
                    let app = self.viewModel.app(at: index)
                    
                    if let icon = self.viewModel.icon(at: index) {
                        cell.setAppIcon(icon)
                    }
                    
                    // Reconfigure the cell to use the new description
                    cell.configure(with: app)
                }
            }
        }
        
        // Called when apps are initially loaded
        viewModel.onAppsLoaded = { [weak self] in
            self?.homeView.tableView.reloadData()
        }
    }
}

// MARK: - UITableViewDataSource & Delegate

extension HomeViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfApps
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: AppCardCell.reuseIdentifier,
            for: indexPath
        ) as? AppCardCell else {
            return UITableViewCell()
        }

        let app = viewModel.app(at: indexPath.row)
        cell.configure(with: app)

        // Apply cached icon immediately (no animation needed — cell was just dequeued)
        if let icon = viewModel.icon(at: indexPath.row) {
            cell.setAppIcon(icon, animated: false)
        }

        cell.onAppStoreTapped = { [weak self] in
            self?.viewModel.openAppStore(at: indexPath.row)
        }

        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
}
