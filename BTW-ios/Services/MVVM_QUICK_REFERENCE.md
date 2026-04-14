# MVVM Quick Reference Guide

## File Organization

```
BTW-ios/
├── Models/
│   ├── PortfolioApp.swift          ✅ Pure data model
│   └── ProfileMenuItem.swift       ✅ Pure data model
│
├── ViewModels/                     ⭐ NEW
│   ├── HomeViewModel.swift         ⭐ NEW - Manages portfolio apps
│   ├── ProfileViewModel.swift      ⭐ NEW - Manages profile & menu
│   ├── SettingsViewModel.swift     ⭐ NEW - Manages settings
│   └── EditProfileViewModel.swift  ⭐ NEW - Manages profile editing
│
├── Views/
│   ├── HomeView.swift              ✅ UI only
│   ├── ProfileView.swift           ✅ UI only
│   ├── SettingsView.swift          ✅ UI only
│   ├── EditProfileView.swift       ✅ UI only
│   ├── ProfileHeaderView.swift     🔄 Enhanced with configure()
│   ├── PortfolioHeaderView.swift   ✅ UI only
│   └── AppCardCell.swift           ✅ UI only
│
├── ViewControllers/
│   ├── HomeViewController.swift            🔄 Refactored to use ViewModel
│   ├── ProfileViewController.swift         🔄 Refactored to use ViewModel
│   ├── SettingsViewController.swift        🔄 Refactored to use ViewModel
│   └── EditProfileViewController.swift     🔄 Refactored to use ViewModel
│
└── Services/
    ├── AppStoreService.swift       ✅ Unchanged - Used by ViewModels
    └── APIService.swift            ✅ Unchanged
```

Legend:
- ✅ No changes
- 🔄 Refactored/Modified
- ⭐ New file

---

## ViewModel Cheat Sheet

### HomeViewModel
```swift
// Properties
viewModel.numberOfApps              // Int - count of apps
viewModel.apps                      // [PortfolioApp] - all apps

// Methods
viewModel.app(at: index)            // Get app at index
viewModel.icon(at: index)           // Get cached icon
viewModel.fetchAppData()            // Start fetching from App Store
viewModel.openAppStore(at: index)   // Open App Store URL

// Callbacks
viewModel.onAppDataUpdated = { index in
    // Update UI for app at index
}
viewModel.onAppsLoaded = {
    // Reload table
}
```

### ProfileViewModel
```swift
// Properties
viewModel.userName                  // "Cassiano Leão"
viewModel.userHandle               // "@cassianoleao"
viewModel.userBio                  // "iOS Developer..."
viewModel.userInitials             // "CL"
viewModel.postsCount               // "42"
viewModel.followersCount           // "1.2K"
viewModel.followingCount           // "386"
viewModel.numberOfSections         // Int

// Methods
viewModel.numberOfItems(in: section)        // Items in section
viewModel.sectionTitle(for: section)        // Section title
viewModel.menuItem(at: indexPath)           // Get menu item
viewModel.handleMenuSelection(at: indexPath) // Handle tap
viewModel.isLogoutItem(at: indexPath)       // Check if logout

// Callbacks
viewModel.onLogoutRequested = {
    // Show logout alert
}
viewModel.onEditProfileRequested = {
    // Navigate to edit screen
}
viewModel.onSettingsRequested = {
    // Navigate to settings
}
```

### SettingsViewModel
```swift
// Properties
viewModel.numberOfSections          // Int
viewModel.appVersion               // "1.0.0"

// Methods
viewModel.numberOfRows(in: section)         // Rows in section
viewModel.sectionTitle(for: section)        // Section title
viewModel.cellType(at: indexPath)           // SettingsCellType
viewModel.handleToggle(at: indexPath, isOn: Bool)
viewModel.isVersionCell(at: indexPath)      // Check if version
viewModel.isToggleCell(at: indexPath)       // Check if toggle

// Callbacks
viewModel.onSettingChanged = { indexPath, isOn in
    // Handle setting change
}

// Models
SettingsCellType.toggle(title, icon, tintColor, isOn)
SettingsCellType.navigation(title, icon, tintColor, detail)
```

### EditProfileViewModel
```swift
// Properties
viewModel.name                     // String
viewModel.username                 // String (with @)
viewModel.bio                      // String
viewModel.initials                 // String
viewModel.isValidProfile           // Bool - computed

// Methods
viewModel.saveProfile()            // Validate and save
viewModel.updateUsername(text)     // Ensures @ prefix

// Static
EditProfileViewModel.loadFromStorage()  // Load saved data

// Callbacks
viewModel.onProfileSaved = {
    // Show success, pop view
}
viewModel.onValidationError = { errorMessage in
    // Show error alert
}
```

---

## Common Patterns

### Pattern 1: Initialize ViewModel
```swift
private let viewModel = HomeViewModel()
```

### Pattern 2: Bind ViewModel in viewDidLoad
```swift
override func viewDidLoad() {
    super.viewDidLoad()
    bindViewModel()
}

private func bindViewModel() {
    viewModel.onDataUpdated = { [weak self] in
        self?.tableView.reloadData()
    }
}
```

### Pattern 3: Use ViewModel in DataSource
```swift
func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    viewModel.numberOfItems
}

func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let data = viewModel.item(at: indexPath.row)
    cell.configure(with: data)
    return cell
}
```

### Pattern 4: Handle User Actions
```swift
func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    viewModel.handleSelection(at: indexPath)
    // ViewModel will trigger appropriate callback
}
```

### Pattern 5: Configure Views
```swift
private func setupHeader() {
    let header = ProfileHeaderView()
    header.configure(
        name: viewModel.userName,
        username: viewModel.userHandle,
        bio: viewModel.userBio,
        // ...
    )
}
```

---

## Data Persistence

### Settings (UserDefaults)
```swift
// In SettingsViewModel
UserDefaults.standard.set(value, forKey: "pushNotifications")
let value = UserDefaults.standard.bool(forKey: "pushNotifications")
```

### Profile (UserDefaults)
```swift
// In EditProfileViewModel
UserDefaults.standard.set(name, forKey: "userName")
let name = UserDefaults.standard.string(forKey: "userName") ?? "Default"
```

---

## Callback Pattern Rules

### ✅ DO
```swift
viewModel.onDataUpdated = { [weak self] in
    self?.updateUI()
}
```

### ❌ DON'T (Retain Cycle)
```swift
viewModel.onDataUpdated = {
    self.updateUI()  // Strong reference!
}
```

### ✅ DO (Multiple callbacks)
```swift
private func bindViewModel() {
    viewModel.onSuccess = { [weak self] in
        self?.showSuccess()
    }
    
    viewModel.onError = { [weak self] error in
        self?.showError(error)
    }
}
```

---

## Testing Examples

### Test ViewModel Independently
```swift
@Test("App count is correct")
func testAppCount() {
    let viewModel = HomeViewModel()
    #expect(viewModel.numberOfApps == 2)
}
```

### Test Callbacks
```swift
@Test("Callback triggers")
func testCallback() {
    let viewModel = ProfileViewModel()
    var called = false
    
    viewModel.onLogoutRequested = {
        called = true
    }
    
    // Simulate action
    viewModel.handleMenuSelection(at: logoutIndexPath)
    
    #expect(called == true)
}
```

### Test Validation
```swift
@Test("Validation works")
func testValidation() {
    let viewModel = EditProfileViewModel(name: "", username: "@test", bio: "", initials: "")
    #expect(viewModel.isValidProfile == false)
}
```

---

## Responsibilities

### Model
- Pure data structures
- No logic
- Codable/Decodable if needed

### ViewModel
- Business logic
- Data transformation
- Network calls (through services)
- Validation
- State management
- Callbacks/Publishers

### View
- UI components only
- Layout
- Styling
- No business logic
- Can have `configure()` method

### ViewController
- Creates ViewModel
- Binds View to ViewModel
- Responds to callbacks
- Navigation
- Minimal logic (coordination only)

### Service
- Network calls
- Database access
- External API integration
- Independent of architecture

---

## When to Create a New ViewModel

Create a new ViewModel when:
1. ✅ New screen with unique data/logic
2. ✅ Complex business logic that needs testing
3. ✅ Data transformation needed
4. ✅ Multiple data sources to coordinate

Don't create ViewModel when:
1. ❌ Simple static view (like AboutViewController)
2. ❌ Pure navigation coordinator
3. ❌ Reusable UI component (use View/Cell instead)

---

## Migration Checklist

When converting a new MVC screen to MVVM:

- [ ] Create ViewModel class
- [ ] Move data properties to ViewModel
- [ ] Move business logic to ViewModel
- [ ] Create callbacks for state changes
- [ ] Update ViewController to use ViewModel
- [ ] Bind callbacks in `viewDidLoad`
- [ ] Update table/collection data sources to use ViewModel
- [ ] Test ViewModel independently
- [ ] Remove business logic from ViewController
- [ ] Make View configurable (if needed)

---

## Common Mistakes to Avoid

1. **❌ Passing Views to ViewModels**
   ```swift
   // BAD
   viewModel.updateTableView(tableView)
   ```
   ```swift
   // GOOD
   viewModel.onDataUpdated = { [weak self] in
       self?.tableView.reloadData()
   }
   ```

2. **❌ ViewModels Importing UIKit for UI**
   ```swift
   // BAD
   import UIKit
   func showAlert() {
       let alert = UIAlertController(...)
   }
   ```
   ```swift
   // GOOD
   var onErrorOccurred: ((String) -> Void)?
   // ViewController handles the alert
   ```

3. **❌ ViewControllers with Business Logic**
   ```swift
   // BAD - in ViewController
   private func calculateTotal() -> Double {
       return items.reduce(0) { $0 + $1.price }
   }
   ```
   ```swift
   // GOOD - in ViewModel
   var totalPrice: Double {
       items.reduce(0) { $0 + $1.price }
   }
   ```

4. **❌ ViewModels Knowing About Navigation**
   ```swift
   // BAD
   func handleTap() {
       navigationController.push(...)
   }
   ```
   ```swift
   // GOOD
   var onItemTapped: ((Item) -> Void)?
   // ViewController handles navigation
   ```

---

## Quick Debug Checklist

Issue: View not updating
- [ ] Is callback set in `bindViewModel()`?
- [ ] Is `[weak self]` used in closure?
- [ ] Is ViewModel triggering the callback?
- [ ] Is main thread being used for UI updates?

Issue: Data not saving
- [ ] Is ViewModel's save method being called?
- [ ] Is UserDefaults key correct?
- [ ] Is data being persisted in ViewModel?

Issue: Retain cycle / Memory leak
- [ ] Using `[weak self]` in all closures?
- [ ] Not capturing ViewController in ViewModel?
- [ ] Not storing View in ViewModel?

---

## Resources

- Apple's documentation on separation of concerns
- MVVM articles by iOS developers
- Swift testing framework documentation
- Combine framework for advanced reactive MVVM

---

**Remember**: MVVM is about separation of concerns. Keep it simple, testable, and maintainable!
