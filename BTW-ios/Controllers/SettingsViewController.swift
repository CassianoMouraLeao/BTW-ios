//
//  SettingsViewController.swift
//  BTW-ios
//

import UIKit

class SettingsViewController: UIViewController {

    // MARK: - Properties

    private let settingsView = SettingsView()
    private let viewModel = SettingsViewModel()

    // MARK: - Lifecycle

    override func loadView() {
        view = settingsView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Settings"
        navigationItem.largeTitleDisplayMode = .never
        setupTableView()
        bindViewModel()
    }

    // MARK: - Setup

    private func setupTableView() {
        settingsView.tableView.delegate = self
        settingsView.tableView.dataSource = self
        settingsView.tableView.register(UITableViewCell.self, forCellReuseIdentifier: "SettingsCell")
    }
    
    private func bindViewModel() {
        viewModel.onSettingChanged = { [weak self] indexPath, isOn in
            // Handle setting changes if needed (e.g., show confirmation, update UI)
            print("Setting at \(indexPath) changed to \(isOn)")
        }
    }
}

// MARK: - UITableViewDataSource & Delegate

extension SettingsViewController: UITableViewDataSource, UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        viewModel.numberOfSections
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows(in: section)
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        viewModel.sectionTitle(for: section)
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SettingsCell", for: indexPath)
        let cellType = viewModel.cellType(at: indexPath)

        switch cellType {
        case .toggle(let title, let icon, let tint, let isOn):
            var config = cell.defaultContentConfiguration()
            config.text = title
            config.image = UIImage(systemName: icon)
            config.imageProperties.tintColor = tint
            cell.contentConfiguration = config
            cell.accessoryType = .none
            cell.selectionStyle = .none

            let toggle = UISwitch()
            toggle.isOn = isOn
            toggle.onTintColor = tint
            toggle.tag = indexPath.section * 1000 + indexPath.row
            toggle.addTarget(self, action: #selector(toggleChanged(_:)), for: .valueChanged)
            cell.accessoryView = toggle

        case .navigation(let title, let icon, let tint, let detail):
            var config = cell.defaultContentConfiguration()
            config.text = title
            config.image = UIImage(systemName: icon)
            config.imageProperties.tintColor = tint
            config.secondaryText = detail
            cell.contentConfiguration = config
            cell.accessoryType = viewModel.isVersionCell(at: indexPath) ? .none : .disclosureIndicator
            cell.accessoryView = nil
            cell.selectionStyle = viewModel.isVersionCell(at: indexPath) ? .none : .default
        }

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        // Handle navigation items if needed
        if !viewModel.isVersionCell(at: indexPath) && !viewModel.isToggleCell(at: indexPath) {
            // Could navigate to detail screens here
        }
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        54
    }
    
    // MARK: - Actions
    
    @objc private func toggleChanged(_ sender: UISwitch) {
        let section = sender.tag / 1000
        let row = sender.tag % 1000
        let indexPath = IndexPath(row: row, section: section)
        
        viewModel.handleToggle(at: indexPath, isOn: sender.isOn)
    }
}
