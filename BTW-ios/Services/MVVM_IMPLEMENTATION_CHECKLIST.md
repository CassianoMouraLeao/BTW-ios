# MVVM Implementation Checklist

## 📋 Complete Step-by-Step Guide

This checklist will guide you through implementing the MVVM refactoring in your Xcode project.

---

## Phase 1: Project Structure Setup (30 minutes)

### Step 1: Create Folder Groups in Xcode

Open your project in Xcode and follow these steps:

#### 1.1 Create Top-Level Groups
- [ ] Right-click on **BTW-ios** project in navigator
- [ ] Select **New Group** → Name it `Application`
- [ ] Repeat for: `Core`, `Models`, `ViewModels`, `Views`, `ViewControllers`

#### 1.2 Create Core Subgroups
- [ ] Right-click on **Core** group
- [ ] Create subgroup: `Services`
- [ ] Create subgroup: `Utilities`

#### 1.3 Create ViewModels Subgroups
- [ ] Right-click on **ViewModels** group
- [ ] Create subgroups: `Home`, `Profile`, `Settings`, `EditProfile`

#### 1.4 Create Views Subgroups
- [ ] Right-click on **Views** group
- [ ] Create subgroups: `Home`, `Profile`, `Settings`, `EditProfile`
- [ ] Right-click on **Views/Home**
- [ ] Create subgroup: `Cells`

#### 1.5 Create ViewControllers Subgroups
- [ ] Right-click on **ViewControllers** group
- [ ] Create subgroups: `Home`, `Profile`, `Settings`, `EditProfile`

---

## Phase 2: Move Existing Files (15 minutes)

### Step 2: Organize Application Files

- [ ] Drag `AppDelegate.swift` → `Application/`
- [ ] Drag `SceneDelegate.swift` → `Application/`
- [ ] Drag `AppConfig.swift` → `Application/`

### Step 3: Organize Core Files

- [ ] Drag `AppStoreService.swift` → `Core/Services/`
- [ ] Drag `APIService.swift` → `Core/Services/`
- [ ] Drag `Logger.swift` → `Core/Utilities/`

### Step 4: Organize Models

- [ ] Drag `PortfolioApp.swift` → `Models/`
- [ ] Drag `ProfileMenuItem.swift` → `Models/`

### Step 5: Organize Views

- [ ] Drag `HomeView.swift` → `Views/Home/`
- [ ] Drag `PortfolioHeaderView.swift` → `Views/Home/`
- [ ] Drag `AppCardCell.swift` → `Views/Home/Cells/`
- [ ] Drag `ProfileHeaderView.swift` → `Views/Profile/`
- [ ] Drag `SettingsView.swift` → `Views/Settings/`
- [ ] Drag `EditProfileView.swift` → `Views/EditProfile/`

### Step 6: Rename and Move Profile View

- [ ] Right-click on `ThirdView.swift`
- [ ] Select **Rename**
- [ ] Change name to `ProfileView.swift`
- [ ] Drag `ProfileView.swift` → `Views/Profile/`

### Step 7: Organize ViewControllers

- [ ] Drag `MainTabBarController.swift` → `ViewControllers/` (root level)
- [ ] Drag `HomeViewController.swift` → `ViewControllers/Home/`
- [ ] Drag `ProfileViewController.swift` → `ViewControllers/Profile/`
- [ ] Drag `SettingsViewController.swift` → `ViewControllers/Settings/`
- [ ] Drag `EditProfileViewController.swift` → `ViewControllers/EditProfile/`

---

## Phase 3: Create ViewModel Files (20 minutes)

### Step 8: Create HomeViewModel.swift

- [ ] Right-click on `ViewModels/Home/`
- [ ] Select **New File** → **Swift File**
- [ ] Name it `HomeViewModel.swift`
- [ ] Copy this code:

```swift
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
```

### Step 9: Create ProfileViewModel.swift

- [ ] Right-click on `ViewModels/Profile/`
- [ ] Select **New File** → **Swift File**
- [ ] Name it `ProfileViewModel.swift`
- [ ] Copy this code:

```swift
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
```

### Step 10: Create SettingsViewModel.swift

- [ ] Right-click on `ViewModels/Settings/`
- [ ] Select **New File** → **Swift File**
- [ ] Name it `SettingsViewModel.swift`
- [ ] Copy the code from the SettingsViewModel I created earlier
  (The file is too long to include here - refer to the previous conversation)

### Step 11: Create EditProfileViewModel.swift

- [ ] Right-click on `ViewModels/EditProfile/`
- [ ] Select **New File** → **Swift File**
- [ ] Name it `EditProfileViewModel.swift`
- [ ] Copy the code from the EditProfileViewModel I created earlier
  (The file is too long to include here - refer to the previous conversation)

---

## Phase 4: Verify Changes (10 minutes)

### Step 12: Build Project

- [ ] Clean Build Folder: **Shift + Cmd + K**
- [ ] Build Project: **Cmd + B**
- [ ] Fix any import errors that appear
- [ ] Ensure all files show correct target membership

### Step 13: Test App

- [ ] Run app on simulator: **Cmd + R**
- [ ] Test Home tab - verify apps load
- [ ] Test Profile tab - verify menu works
- [ ] Tap Edit Profile - verify navigation
- [ ] Test Settings - verify toggles work
- [ ] Test all navigation flows

---

## Phase 5: Final Verification

### Step 14: Visual Inspection

Your Xcode Navigator should look like this:

```
▼ BTW-ios
  ▼ Application
    • AppDelegate.swift
    • SceneDelegate.swift
    • AppConfig.swift
  ▼ Core
    ▼ Services
      • AppStoreService.swift
      • APIService.swift
    ▼ Utilities
      • Logger.swift
  ▼ Models
    • PortfolioApp.swift
    • ProfileMenuItem.swift
  ▼ ViewModels
    ▼ Home
      • HomeViewModel.swift
    ▼ Profile
      • ProfileViewModel.swift
    ▼ Settings
      • SettingsViewModel.swift
    ▼ EditProfile
      • EditProfileViewModel.swift
  ▼ Views
    ▼ Home
      • HomeView.swift
      • PortfolioHeaderView.swift
      ▼ Cells
        • AppCardCell.swift
    ▼ Profile
      • ProfileView.swift
      • ProfileHeaderView.swift
    ▼ Settings
      • SettingsView.swift
    ▼ EditProfile
      • EditProfileView.swift
  ▼ ViewControllers
    • MainTabBarController.swift
    ▼ Home
      • HomeViewController.swift
    ▼ Profile
      • ProfileViewController.swift
    ▼ Settings
      • SettingsViewController.swift
    ▼ EditProfile
      • EditProfileViewController.swift
  ▼ Resources
    • Assets.xcassets
  ▼ BTW_iosTests
    • BTW_iosTests.swift
  ▼ BTW_iosUITests
    • BTW_iosUITests.swift
    • BTW_iosUITestsLaunchTests.swift
```

### Step 15: Checklist Verification

- [ ] All groups (folders) are created
- [ ] All files are in correct locations
- [ ] ThirdView.swift is renamed to ProfileView.swift
- [ ] All 4 ViewModel files are created
- [ ] All ViewControllers are using ViewModels
- [ ] Project builds without errors
- [ ] App runs correctly
- [ ] No console warnings

---

## 🎉 Completion

Once all checkboxes are marked, your MVVM refactoring is complete!

### Next Steps:

1. **Commit Changes**
   ```bash
   git add .
   git commit -m "Refactor to MVVM architecture"
   git push
   ```

2. **Review Documentation**
   - Read MVVM_REFACTORING_SUMMARY.md for details
   - Keep PROJECT_STRUCTURE_GUIDE.md for reference

3. **Optional: Add Tests**
   - Create unit tests for ViewModels
   - Follow examples in MVVM_REFACTORING_SUMMARY.md

---

## ⚠️ Troubleshooting

### Build Errors
**Problem:** "Cannot find 'HomeViewModel' in scope"  
**Solution:** Make sure you created all ViewModel files and they're in the BTW-ios target

### Import Errors
**Problem:** "No such module 'UIKit'"  
**Solution:** Add `import UIKit` at the top of ViewModel files

### Missing Files
**Problem:** File appears red in navigator  
**Solution:** 
1. Select the file
2. Open File Inspector (⌥⌘1)
3. Click folder icon to relocate file

### Target Membership
**Problem:** File not building  
**Solution:**
1. Select file in navigator
2. Open File Inspector (⌥⌘1)
3. Check "BTW-ios" under Target Membership

---

## 📞 Quick Tips

- **Undo file move:** Cmd + Z works in Xcode navigator
- **Find file fast:** Cmd + Shift + O then type filename
- **Clean build:** Shift + Cmd + K if things act weird
- **Restart Xcode:** Sometimes needed after major changes

---

**Estimated Total Time:** 75 minutes

**Difficulty:** Moderate (requires careful attention to detail)

**Reward:** Clean MVVM architecture! 🎉
