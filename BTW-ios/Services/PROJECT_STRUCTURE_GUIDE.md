# Project Structure Reorganization Guide

## 🎯 Objective
Reorganize BTW-ios project to follow proper MVVM folder structure with clear separation of concerns.

---

## 📁 Recommended Folder Structure

```
BTW-ios/
│
├── Application/
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   └── AppConfig.swift
│
├── Core/
│   ├── Services/
│   │   ├── AppStoreService.swift
│   │   └── APIService.swift
│   └── Utilities/
│       └── Logger.swift
│
├── Models/
│   ├── PortfolioApp.swift
│   └── ProfileMenuItem.swift
│
├── ViewModels/
│   ├── Home/
│   │   └── HomeViewModel.swift
│   ├── Profile/
│   │   └── ProfileViewModel.swift
│   ├── Settings/
│   │   └── SettingsViewModel.swift
│   └── EditProfile/
│       └── EditProfileViewModel.swift
│
├── Views/
│   ├── Home/
│   │   ├── HomeView.swift
│   │   ├── PortfolioHeaderView.swift
│   │   └── Cells/
│   │       └── AppCardCell.swift
│   ├── Profile/
│   │   ├── ProfileView.swift (currently ThirdView.swift)
│   │   └── ProfileHeaderView.swift
│   ├── Settings/
│   │   └── SettingsView.swift
│   └── EditProfile/
│       └── EditProfileView.swift
│
├── ViewControllers/
│   ├── MainTabBarController.swift
│   ├── Home/
│   │   └── HomeViewController.swift
│   ├── Profile/
│   │   └── ProfileViewController.swift
│   ├── Settings/
│   │   └── SettingsViewController.swift
│   └── EditProfile/
│       └── EditProfileViewController.swift
│
├── Resources/
│   ├── Assets.xcassets
│   └── LaunchScreen.storyboard
│
└── Tests/
    ├── BTW_iosTests/
    │   ├── ViewModelTests/
    │   │   ├── HomeViewModelTests.swift
    │   │   ├── ProfileViewModelTests.swift
    │   │   ├── SettingsViewModelTests.swift
    │   │   └── EditProfileViewModelTests.swift
    │   └── BTW_iosTests.swift
    └── BTW_iosUITests/
        ├── BTW_iosUITests.swift
        └── BTW_iosUITestsLaunchTests.swift
```

---

## 📝 Step-by-Step Reorganization

### Step 1: Create Folder Groups in Xcode

1. **Right-click on BTW-ios project** in Xcode navigator
2. Select **"New Group"**
3. Create these top-level groups:
   - Application
   - Core
   - Models
   - ViewModels
   - Views
   - ViewControllers
   - Resources
   - Tests (if not exists)

### Step 2: Create Subgroups

Under each group, create subgroups as shown in the structure above.

#### Application (no subgroups needed)
- Just move files here

#### Core
- Create subgroups: `Services`, `Utilities`

#### Models (no subgroups needed)
- Just move model files here

#### ViewModels
- Create subgroups: `Home`, `Profile`, `Settings`, `EditProfile`

#### Views
- Create subgroups: `Home`, `Profile`, `Settings`, `EditProfile`
- Under Home, create `Cells` subgroup

#### ViewControllers
- Create subgroups: `Home`, `Profile`, `Settings`, `EditProfile`

---

## 🔄 File Movements and Renames

### Files to Move (Drag and Drop in Xcode)

#### To Application/
- ✅ AppDelegate.swift
- ✅ SceneDelegate.swift
- ✅ AppConfig.swift

#### To Core/Services/
- ✅ AppStoreService.swift
- ✅ APIService.swift

#### To Core/Utilities/
- ✅ Logger.swift

#### To Models/
- ✅ PortfolioApp.swift
- ✅ ProfileMenuItem.swift

#### To ViewModels/Home/
- ⭐ HomeViewModel.swift (NEW - create this file)

#### To ViewModels/Profile/
- ⭐ ProfileViewModel.swift (NEW - create this file)

#### To ViewModels/Settings/
- ⭐ SettingsViewModel.swift (NEW - create this file)

#### To ViewModels/EditProfile/
- ⭐ EditProfileViewModel.swift (NEW - create this file)

#### To Views/Home/
- ✅ HomeView.swift
- ✅ PortfolioHeaderView.swift

#### To Views/Home/Cells/
- ✅ AppCardCell.swift

#### To Views/Profile/
- 🔄 ThirdView.swift → **RENAME TO** ProfileView.swift
- ✅ ProfileHeaderView.swift

#### To Views/Settings/
- ✅ SettingsView.swift

#### To Views/EditProfile/
- ✅ EditProfileView.swift

#### To ViewControllers/ (root)
- ✅ MainTabBarController.swift

#### To ViewControllers/Home/
- ✅ HomeViewController.swift

#### To ViewControllers/Profile/
- ✅ ProfileViewController.swift

#### To ViewControllers/Settings/
- ✅ SettingsViewController.swift

#### To ViewControllers/EditProfile/
- ✅ EditProfileViewController.swift

---

## ⚠️ Important: File Renaming

### ThirdView.swift → ProfileView.swift

**Current file content:**
```swift
class ProfileView: UIView {
    let tableView: UITableView = { ... }()
    // ...
}
```

**Action Required:**
1. Right-click on `ThirdView.swift` in Xcode
2. Select **"Rename"**
3. Change to `ProfileView.swift`
4. Xcode will automatically update all references

---

## 🆕 New Files to Create

You need to create these ViewModel files. I've provided the complete code for each:

### 1. Create HomeViewModel.swift
**Location:** ViewModels/Home/HomeViewModel.swift

**Instructions:**
1. Right-click on `ViewModels/Home/` group
2. New File → Swift File
3. Name it `HomeViewModel.swift`
4. Copy the code from the HomeViewModel.swift file I created earlier

### 2. Create ProfileViewModel.swift
**Location:** ViewModels/Profile/ProfileViewModel.swift

**Instructions:**
1. Right-click on `ViewModels/Profile/` group
2. New File → Swift File
3. Name it `ProfileViewModel.swift`
4. Copy the code from the ProfileViewModel.swift file I created earlier

### 3. Create SettingsViewModel.swift
**Location:** ViewModels/Settings/SettingsViewModel.swift

**Instructions:**
1. Right-click on `ViewModels/Settings/` group
2. New File → Swift File
3. Name it `SettingsViewModel.swift`
4. Copy the code from the SettingsViewModel.swift file I created earlier

### 4. Create EditProfileViewModel.swift
**Location:** ViewModels/EditProfile/EditProfileViewModel.swift

**Instructions:**
1. Right-click on `ViewModels/EditProfile/` group
2. New File → Swift File
3. Name it `EditProfileViewModel.swift`
4. Copy the code from the EditProfileViewModel.swift file I created earlier

---

## ✅ Verification Checklist

After reorganizing, verify:

### Folder Structure
- [ ] All folders are created in Xcode Navigator
- [ ] Folder structure matches the recommended structure
- [ ] Files are in correct folders

### Files
- [ ] ThirdView.swift is renamed to ProfileView.swift
- [ ] All ViewModel files are created
- [ ] All ViewControllers are updated with ViewModel code
- [ ] No files are missing or duplicated

### Build
- [ ] Project builds without errors
- [ ] All imports are resolved
- [ ] No missing file references

### Functionality
- [ ] App runs correctly
- [ ] All screens work as before
- [ ] Navigation works
- [ ] Data persistence works

---

## 🎨 Xcode Navigator Visual Guide

After reorganization, your Xcode navigator should look like this:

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
    • LaunchScreen.storyboard
  ▼ Tests
    ▼ BTW_iosTests
      • BTW_iosTests.swift
    ▼ BTW_iosUITests
      • BTW_iosUITests.swift
      • BTW_iosUITestsLaunchTests.swift
```

---

## 📌 Important Notes

### About Xcode Groups vs Folders

- **Groups (Yellow folders)**: Logical organization in Xcode only
- **Folders (Blue folders)**: Physical folders on disk

For this project, using **Groups** is recommended. They give you flexibility without affecting the file system structure.

### How to Create Groups

1. Right-click on parent group
2. Select "New Group" (NOT "New Group with Folder")
3. This creates a yellow folder icon
4. Name it appropriately

### How to Move Files

1. Simply drag and drop files in Xcode navigator
2. Xcode will ask if you want to move or copy
3. Choose "Move" to keep single reference
4. No code changes needed - Xcode updates references

### Keep Targets Configured

When moving files, ensure they remain in the correct target:
- Main app files → BTW-ios target
- Test files → BTW-iosTests target
- UI test files → BTW-iosUITests target

---

## 🔧 Troubleshooting

### "File not found" errors after moving
**Solution:** 
1. Select the file in navigator
2. Open File Inspector (⌥⌘1)
3. Check "Target Membership"
4. Ensure correct target is checked

### Import errors
**Solution:**
- Clean build folder (Shift + Cmd + K)
- Rebuild project (Cmd + B)

### Missing files
**Solution:**
1. Check if file exists in old location
2. Re-add file if needed: Right-click group → Add Files
3. Make sure "Copy items if needed" is unchecked

---

## 📖 Naming Conventions Used

### Folders/Groups
- **PascalCase** for group names (e.g., ViewModels, EditProfile)
- **Descriptive** names that indicate purpose
- **Plural** for containers (Models, Views, ViewControllers)
- **Singular** for specific features (Home, Profile, Settings)

### Files
- **PascalCase** for all Swift files
- **Descriptive** names that match the class/struct inside
- **Suffixes** to indicate type:
  - ViewModel for view models (HomeViewModel)
  - View for views (HomeView)
  - ViewController for controllers (HomeViewController)
  - Service for services (AppStoreService)

### Code Organization
- One main type per file
- File name matches main type name
- Related types can be in same file if small (e.g., SettingsCellType enum)

---

## 🎯 Benefits of This Structure

✅ **Clear Separation**: Each layer has its own folder  
✅ **Easy Navigation**: Find files quickly by feature  
✅ **Scalability**: Easy to add new features  
✅ **Team Collaboration**: Everyone knows where to put files  
✅ **MVVM Clarity**: Architecture is visible in structure  
✅ **Testing**: Test files mirror main structure  

---

## 🚀 Next Steps

After completing the reorganization:

1. ✅ Build and run the app
2. ✅ Test all features
3. ✅ Commit changes to version control
4. ✅ Update team documentation
5. ✅ Create unit tests in proper folders
6. ✅ Review MVVM_REFACTORING_SUMMARY.md for code details

---

## 📞 Quick Reference

| Need to...                    | Look in...                          |
|------------------------------|-------------------------------------|
| Add new feature              | Create folders in all layers        |
| Add new ViewModel            | ViewModels/FeatureName/             |
| Add new View                 | Views/FeatureName/                  |
| Add new ViewController       | ViewControllers/FeatureName/        |
| Add new Model                | Models/                             |
| Add new Service              | Core/Services/                      |
| Add new Utility              | Core/Utilities/                     |
| Find app configuration       | Application/                        |
| Write tests                  | Tests/BTW_iosTests/                 |

---

Remember: This structure is a **recommendation**. Adjust it to fit your team's needs and preferences!
