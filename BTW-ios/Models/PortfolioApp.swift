//
//  PortfolioApp.swift
//  BTW-ios
//

import UIKit

struct PortfolioApp {
    let name: String
    let category: String
    let role: String
    let description: String
    let appStoreURL: String
    let accentColor: UIColor
    let iconName: String
    /// Description fetched from the App Store (if available)
    var fetchedDescription: String?
}
