//
//  ProfileMenuItem.swift
//  BTW-ios
//

import UIKit

struct ProfileMenuSection {
    let title: String?
    let items: [ProfileMenuItem]
}

struct ProfileMenuItem {
    let title: String
    let systemIcon: String
    let tintColor: UIColor
}
