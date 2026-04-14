//
//  ProfileViewModel.swift
//  BTW-ios
//

import UIKit

class ProfileViewModel {
    
    // MARK: - Properties
    
    private(set) var sections: [ProfileMenuSection] = []
    
    // Profile data
    var userName: String = "Cassiano Leão"
    var userHandle: String = "@cassianoleao"
    var userBio: String = "iOS Developer • Swift enthusiast\nBuilding great experiences 🚀"
    var userInitials: String = "CL"
    
    // Stats
    var postsCount: String = "42"
    var followersCount: String = "1.2K"
    var followingCount: String = "386"
    
    // MARK: - Callbacks
    
    var onLogoutRequested: (() -> Void)?
    var onEditProfileRequested: (() -> Void)?
    var onSettingsRequested: (() -> Void)?
    
    // MARK: - Computed Properties
    
    var numberOfSections: Int {
        sections.count
    }
    
    // MARK: - Initialization
    
    init() {
        loadMenuSections()
    }
    
    // MARK: - Public Methods
    
    func numberOfItems(in section: Int) -> Int {
        guard section < sections.count else { return 0 }
        return sections[section].items.count
    }
    
    func sectionTitle(for section: Int) -> String? {
        guard section < sections.count else { return nil }
        return sections[section].title
    }
    
    func menuItem(at indexPath: IndexPath) -> ProfileMenuItem {
        sections[indexPath.section].items[indexPath.row]
    }
    
    func handleMenuSelection(at indexPath: IndexPath) {
        let item = menuItem(at: indexPath)
        
        switch item.title {
        case "Settings":
            onSettingsRequested?()
        case "Log Out":
            onLogoutRequested?()
        default:
            // Handle other menu items as needed
            break
        }
    }
    
    func isLogoutItem(at indexPath: IndexPath) -> Bool {
        menuItem(at: indexPath).title == "Log Out"
    }
    
    // MARK: - Private Methods
    
    private func loadMenuSections() {
        sections = [
            ProfileMenuSection(title: "Content", items: [
                ProfileMenuItem(title: "My Posts", systemIcon: "photo.stack.fill", tintColor: .systemBlue),
                ProfileMenuItem(title: "Saved Items", systemIcon: "bookmark.fill", tintColor: .systemOrange),
                ProfileMenuItem(title: "Achievements", systemIcon: "star.fill", tintColor: .systemYellow)
            ]),
            ProfileMenuSection(title: "Account", items: [
                ProfileMenuItem(title: "Settings", systemIcon: "gearshape.fill", tintColor: .systemGray),
                ProfileMenuItem(title: "Help & Support", systemIcon: "questionmark.circle.fill", tintColor: .systemTeal)
            ]),
            ProfileMenuSection(title: nil, items: [
                ProfileMenuItem(title: "Log Out", systemIcon: "rectangle.portrait.and.arrow.right", tintColor: .systemRed)
            ])
        ]
    }
}
