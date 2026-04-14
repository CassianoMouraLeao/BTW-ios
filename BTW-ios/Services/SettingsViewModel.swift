//
//  SettingsViewModel.swift
//  BTW-ios
//

import UIKit

// MARK: - Settings Models

enum SettingsCellType {
    case toggle(title: String, icon: String, tintColor: UIColor, isOn: Bool)
    case navigation(title: String, icon: String, tintColor: UIColor, detail: String?)
}

struct SettingsSection {
    let title: String
  var rows: [SettingsCellType]
}

// MARK: - SettingsViewModel

class SettingsViewModel {
    
    // MARK: - Properties
    
    private(set) var sections: [SettingsSection] = []
    
    // MARK: - Callbacks
    
    var onSettingChanged: ((IndexPath, Bool) -> Void)?
    
    // MARK: - Computed Properties
    
    var numberOfSections: Int {
        sections.count
    }
    
    var appVersion: String {
        "1.0.0"
    }
    
    // MARK: - Initialization
    
    init() {
        loadSettings()
    }
    
    // MARK: - Public Methods
    
    func numberOfRows(in section: Int) -> Int {
        guard section < sections.count else { return 0 }
        return sections[section].rows.count
    }
    
    func sectionTitle(for section: Int) -> String? {
        guard section < sections.count else { return nil }
        return sections[section].title
    }
    
    func cellType(at indexPath: IndexPath) -> SettingsCellType {
        sections[indexPath.section].rows[indexPath.row]
    }
    
    func handleToggle(at indexPath: IndexPath, isOn: Bool) {
        // Update the internal state
        let section = indexPath.section
        let row = indexPath.row
        
        guard section < sections.count,
              row < sections[section].rows.count else { return }
        
        // Update the setting
        switch sections[section].rows[row] {
        case .toggle(let title, let icon, let tint, _):
            sections[section].rows[row] = .toggle(title: title, icon: icon, tintColor: tint, isOn: isOn)
            
            // Notify observers
            onSettingChanged?(indexPath, isOn)
            
            // In a real app, you might persist this to UserDefaults or a database
            saveSettingValue(title: title, value: isOn)
            
        default:
            break
        }
    }
    
    func isVersionCell(at indexPath: IndexPath) -> Bool {
        guard case .navigation(_, _, _, let detail) = cellType(at: indexPath) else {
            return false
        }
        return detail == appVersion
    }
    
    func isToggleCell(at indexPath: IndexPath) -> Bool {
        if case .toggle = cellType(at: indexPath) {
            return true
        }
        return false
    }
    
    // MARK: - Private Methods
    
    private func loadSettings() {
        // Load settings from UserDefaults or use defaults
        let pushNotificationsEnabled = UserDefaults.standard.bool(forKey: "pushNotifications")
        let emailNotificationsEnabled = UserDefaults.standard.bool(forKey: "emailNotifications")
        let privateAccountEnabled = UserDefaults.standard.bool(forKey: "privateAccount")
        let activityStatusEnabled = UserDefaults.standard.bool(forKey: "activityStatus")
        
        sections = [
            SettingsSection(title: "Notifications", rows: [
                .toggle(title: "Push Notifications", icon: "bell.badge.fill", tintColor: .systemRed, isOn: pushNotificationsEnabled),
                .toggle(title: "Email Notifications", icon: "envelope.fill", tintColor: .systemBlue, isOn: emailNotificationsEnabled)
            ]),
            SettingsSection(title: "Privacy", rows: [
                .toggle(title: "Private Account", icon: "lock.fill", tintColor: .systemIndigo, isOn: privateAccountEnabled),
                .toggle(title: "Activity Status", icon: "circle.fill", tintColor: .systemGreen, isOn: activityStatusEnabled)
            ]),
            SettingsSection(title: "General", rows: [
                .navigation(title: "Appearance", icon: "paintbrush.fill", tintColor: .systemPurple, detail: "System"),
                .navigation(title: "Language", icon: "globe", tintColor: .systemBlue, detail: "English")
            ]),
            SettingsSection(title: "About", rows: [
                .navigation(title: "About BTW", icon: "info.circle.fill", tintColor: .systemTeal, detail: nil),
                .navigation(title: "Version", icon: "tag.fill", tintColor: .systemGray, detail: appVersion)
            ])
        ]
    }
    
    private func saveSettingValue(title: String, value: Bool) {
        switch title {
        case "Push Notifications":
            UserDefaults.standard.set(value, forKey: "pushNotifications")
        case "Email Notifications":
            UserDefaults.standard.set(value, forKey: "emailNotifications")
        case "Private Account":
            UserDefaults.standard.set(value, forKey: "privateAccount")
        case "Activity Status":
            UserDefaults.standard.set(value, forKey: "activityStatus")
        default:
            break
        }
    }
}
