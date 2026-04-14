//
//  HomeViewModel.swift
//  BTW-ios
//

import UIKit

class HomeViewModel {
    
    // MARK: - Properties
    
    private(set) var apps: [PortfolioApp] = []
    private var appIcons: [Int: UIImage] = [:]
    
    // MARK: - Callbacks
    
    /// Called when app data is updated (icon or description fetched)
    var onAppDataUpdated: ((Int) -> Void)?
    
    /// Called when all apps are initially loaded
    var onAppsLoaded: (() -> Void)?
    
    // MARK: - Computed Properties
    
    var numberOfApps: Int {
        apps.count
    }
    
    var portfolioHeaderTitle: String {
        "Apps I've contributed to"
    }
    
    var portfolioHeaderCount: String {
        "\(apps.count) app\(apps.count == 1 ? "" : "s")"
    }
    
    // MARK: - Initialization
    
    init() {
        loadApps()
    }
    
    // MARK: - Public Methods
    
    func app(at index: Int) -> PortfolioApp {
        apps[index]
    }
    
    func icon(at index: Int) -> UIImage? {
        appIcons[index]
    }
    
    func fetchAppData() {
        for (index, app) in apps.enumerated() {
            AppStoreService.shared.fetchAppData(for: app.appStoreURL) { [weak self] data in
                guard let self else { return }
                
                // Update the app with fetched description if available
                if let description = data.description {
                    self.apps[index].fetchedDescription = description
                }
                
                // Update icon if available
                if let icon = data.icon {
                    self.appIcons[index] = icon
                }
                
                // Notify that app data was updated
                self.onAppDataUpdated?(index)
            }
        }
    }
    
    func openAppStore(at index: Int) {
        let urlString = apps[index].appStoreURL
        guard let url = URL(string: urlString) else { return }
        UIApplication.shared.open(url)
    }
    
    // MARK: - Private Methods
    
    private func loadApps() {
        // TODO: In a real app, this might come from a database, API, or configuration file
        apps = [
            PortfolioApp(
                name: "Ringtones ∞",
                category: "Music",
                role: "iOS Developer",
                description: "Create and set custom ringtones directly on your iPhone with an infinite library of sounds.",
                appStoreURL: "https://apps.apple.com/us/app/ringtones-for-iphone-infinity/id1362260035",
                accentColor: .systemBlue,
                iconName: "music.note"
            ),
            PortfolioApp(
                name: "Translate AI",
                category: "Utilities",
                role: "iOS Developer",
                description: "Personal budgeting app that gives users full control over their finances.",
                appStoreURL: "https://apps.apple.com/us/app/translate-ai-pocket-translator/id1375535400",
                accentColor: .systemBlue,
                iconName: "chart.pie.fill"
            )
        ]
        
        onAppsLoaded?()
    }
}
