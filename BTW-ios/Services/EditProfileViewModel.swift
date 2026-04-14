//
//  EditProfileViewModel.swift
//  BTW-ios
//

import Foundation

class EditProfileViewModel {
    
    // MARK: - Properties
    
    var name: String
    var username: String
    var bio: String
    var initials: String
    
    // MARK: - Callbacks
    
    var onProfileSaved: (() -> Void)?
    var onValidationError: ((String) -> Void)?
    
    // MARK: - Computed Properties
    
    var isValidProfile: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !username.trimmingCharacters(in: .whitespaces).isEmpty &&
        username.hasPrefix("@")
    }
    
    // MARK: - Initialization
    
    init(name: String = "Cassiano Leão",
         username: String = "@cassianoleao",
         bio: String = "iOS Developer • Swift enthusiast\nBuilding great experiences 🚀",
         initials: String = "CL") {
        self.name = name
        self.username = username
        self.bio = bio
        self.initials = initials
    }
    
    // MARK: - Public Methods
    
    func saveProfile() {
        guard isValidProfile else {
            if name.trimmingCharacters(in: .whitespaces).isEmpty {
                onValidationError?("Name cannot be empty")
            } else if username.trimmingCharacters(in: .whitespaces).isEmpty {
                onValidationError?("Username cannot be empty")
            } else if !username.hasPrefix("@") {
                onValidationError?("Username must start with @")
            }
            return
        }
        
        // In a real app, you would save to a backend or local storage
        saveToStorage()
        
        // Update initials based on name
        updateInitials()
        
        // Notify that profile was saved
        onProfileSaved?()
    }
    
    func updateUsername(_ text: String) {
        // Ensure username starts with @
        if text.isEmpty {
            username = "@"
        } else if !text.hasPrefix("@") {
            username = "@" + text
        } else {
            username = text
        }
    }
    
    // MARK: - Private Methods
    
    private func saveToStorage() {
        // In a real app, save to UserDefaults, Core Data, or backend
        UserDefaults.standard.set(name, forKey: "userName")
        UserDefaults.standard.set(username, forKey: "userHandle")
        UserDefaults.standard.set(bio, forKey: "userBio")
        UserDefaults.standard.set(initials, forKey: "userInitials")
    }
    
    private func updateInitials() {
        let components = name.components(separatedBy: " ")
        if components.count >= 2 {
            let firstInitial = components[0].prefix(1)
            let lastInitial = components[1].prefix(1)
            initials = "\(firstInitial)\(lastInitial)".uppercased()
        } else if let first = components.first, !first.isEmpty {
            initials = String(first.prefix(2)).uppercased()
        }
        
        UserDefaults.standard.set(initials, forKey: "userInitials")
    }
    
    // MARK: - Static Methods
    
    static func loadFromStorage() -> EditProfileViewModel {
        let name = UserDefaults.standard.string(forKey: "userName") ?? "Cassiano Leão"
        let username = UserDefaults.standard.string(forKey: "userHandle") ?? "@cassianoleao"
        let bio = UserDefaults.standard.string(forKey: "userBio") ?? "iOS Developer • Swift enthusiast\nBuilding great experiences 🚀"
        let initials = UserDefaults.standard.string(forKey: "userInitials") ?? "CL"
        
        return EditProfileViewModel(name: name, username: username, bio: bio, initials: initials)
    }
}
