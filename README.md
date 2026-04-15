# BTW-ios

A portfolio iOS app built with **UIKit + SwiftUI** hybrid architecture, showcasing modularization with **Swift Package Manager (SPM)**.

## Overview

BTW is a tab-based portfolio app that demonstrates modern iOS development practices including MVVM architecture, modular design, and dependency management. The app integrates multiple **independent Swift Packages** as separate GitHub repositories, showing a real-world approach to code organization and reusability.

## Screenshots

| Home | Cart | Profile |
|------|------|---------|
| Portfolio of apps | Shopping experience | User profile |

## Architecture

```
BTW-ios (Main App)
├── UIKit + SwiftUI Hybrid
├── MVVM Architecture
│
├── Swift Package Dependencies (via SPM)
│   ├── CartModule        → github.com/CassianoMouraLeao/CartModule
│   └── OnboardingModule  → github.com/CassianoMouraLeao/OnboardingModule
│
└── CocoaPods
    └── Alamofire (Networking)
```

### App Structure

```
BTW-ios/
├── Controllers/
│   ├── MainTabBarController.swift      # Tab navigation (Home, Cart, Profile)
│   ├── CartViewController.swift        # Hosts CartModule via UIHostingController
│   ├── Home/
│   │   └── HomeViewController.swift    # Portfolio display
│   ├── Profile/
│   │   ├── ProfileViewController.swift
│   │   └── EditProfileViewController.swift
│   └── SettingsViewController.swift
├── Models/                             # Data types
├── Services/                           # ViewModels & networking
├── Views/                              # Custom UI components
└── Utils/                              # Constants & logging
```

## Modularization with SPM

This project uses **Swift Package Manager** to consume features from separate repositories, demonstrating a scalable modular architecture:

### [CartModule](https://github.com/CassianoMouraLeao/CartModule)

A standalone Swift Package containing the complete shopping cart feature:

- **Pure SwiftUI** with MVVM architecture
- Product catalog with search and category filtering
- Cart management (add, remove, update quantities)
- Checkout flow with order confirmation
- Integrated into the main app via `UIHostingController`

### [OnboardingModule](https://github.com/CassianoMouraLeao/OnboardingModule)

A standalone Swift Package for the first-launch onboarding experience:

- **Pure SwiftUI** with animated page transitions
- 4-page walkthrough with spring animations
- Swipe navigation with custom page indicators
- UserDefaults persistence (shows only on first launch)
- Smooth cross-dissolve transition to the main app

### How It Works

Each module is a **separate GitHub repository** added as a remote SPM dependency. The main app imports them like any other framework:

```swift
// SceneDelegate.swift
import OnboardingModule

// Check if onboarding was completed
if OnboardingViewModel.hasCompletedOnboarding() {
    showMainApp()
} else {
    showOnboarding()
}
```

```swift
// CartViewController.swift
import CartModule

let cartView = CartMainView()
let hostingController = UIHostingController(rootView: cartView)
```

## Tech Stack

| Technology | Usage |
|---|---|
| **UIKit** | Main app navigation, tab bar, view controllers |
| **SwiftUI** | Cart and Onboarding modules |
| **Swift Package Manager** | Modular dependency management |
| **CocoaPods** | Alamofire for networking |
| **MVVM** | Architecture pattern across the app |
| **Alamofire** | HTTP networking and API calls |
| **UserDefaults** | Onboarding state persistence |

## Requirements

- iOS 15.0+
- Xcode 15.0+
- Swift 5.9+
- CocoaPods

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/CassianoMouraLeao/BTW-ios.git
cd BTW-ios
```

### 2. Install CocoaPods dependencies

```bash
pod install
```

### 3. Open the workspace

```bash
open BTW-ios.xcworkspace
```

> **Important:** Always open `.xcworkspace`, not `.xcodeproj`.

### 4. Build and Run

Xcode will automatically resolve the SPM dependencies (CartModule and OnboardingModule) from GitHub. Select a simulator and press **Cmd + R**.

## SPM Dependencies

| Package | Repository | Description |
|---|---|---|
| **CartModule** | [GitHub](https://github.com/CassianoMouraLeao/CartModule) | Shopping cart feature module |
| **OnboardingModule** | [GitHub](https://github.com/CassianoMouraLeao/OnboardingModule) | First-launch onboarding flow |

## Author

**Cassiano Leao** - [GitHub](https://github.com/CassianoMouraLeao)

## License

This project is available for portfolio and educational purposes.
